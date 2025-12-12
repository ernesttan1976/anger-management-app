import Foundation
import SwiftUI

class GamificationService {
    static let shared = GamificationService()

    private let persistence = PersistenceController.shared

    private init() {}

    // MARK: - XP and Points

    func addPoints(
        _ amount: Int, source: PointsSourceType, sourceId: UUID? = nil, multiplier: Double = 1.0,
        for user: User
    ) {
        let finalAmount = Int64(Double(amount) * multiplier)

        // Update user XP
        var updatedUser = user
        updatedUser.totalXP += finalAmount

        // Create points history entry
        let history = PointsHistory(
            pointsAmount: finalAmount,
            sourceType: source.rawValue,
            sourceId: sourceId,
            multiplier: multiplier,
            userId: user.id
        )

        updatedUser.pointsHistoryIds.append(history.id)

        // Check for level up
        checkLevelUp(for: &updatedUser)

        // Save
        persistence.saveUser(updatedUser)
        persistence.savePointsHistory(history)

        // Update app state
        DispatchQueue.main.async {
            AppState.shared.totalXP = Int(updatedUser.totalXP)
        }
    }

    func checkLevelUp(for user: inout User) {
        let xpForNextLevel = xpRequiredForLevel(Int(user.level) + 1)

        if user.totalXP >= xpForNextLevel {
            user.level += 1
            let newLevel = Int(user.level)
            DispatchQueue.main.async {
                AppState.shared.level = newLevel
                HapticService.shared.playCelebration()
            }
        }
    }

    func xpRequiredForLevel(_ level: Int) -> Int64 {
        // Exponential XP curve: 100 * level^2
        return Int64(100 * level * level)
    }

    // MARK: - Streaks

    func updateStreak(type: StreakType, for user: User) {
        var updatedUser = user
        let streaks = persistence.getStreaks(for: user.id, type: type)

        if var streak = streaks.first {
            let calendar = Calendar.current
            if let lastDate = streak.lastActivityDate,
                calendar.isDateInToday(lastDate)
            {
                // Already updated today
                return
            }

            if let lastDate = streak.lastActivityDate,
                calendar.isDate(
                    lastDate,
                    inSameDayAs: calendar.date(
                        byAdding: Calendar.Component.day, value: -1, to: Date()) ?? Date())
            {
                // Consecutive day
                streak.currentCount += 1
            } else {
                // Reset streak
                streak.currentCount = 1
            }

            streak.lastActivityDate = Date()

            if streak.currentCount > streak.longestCount {
                streak.longestCount = streak.currentCount
                if type == .gratitude {
                    updatedUser.longestStreak = streak.longestCount
                }
            }

            persistence.saveStreak(streak)
        } else {
            // Create new streak
            let streak = Streak(
                streakType: type.rawValue,
                currentCount: 1,
                lastActivityDate: Date(),
                longestCount: 1,
                userId: user.id
            )

            updatedUser.streakIds.append(streak.id)
            persistence.saveStreak(streak)
        }

        persistence.saveUser(updatedUser)

        DispatchQueue.main.async {
            if type == .gratitude {
                AppState.shared.currentStreak = Int(updatedUser.currentStreak)
            }
        }
    }

    // MARK: - Achievements

    func checkAchievements(for user: User) {
        // Check various achievement conditions
        checkFirstFeeding(for: user)
        checkPetCaretaker(for: user)
        checkMoodTracker(for: user)
        checkIncidentLogger(for: user)
        // Add more achievement checks as needed
    }

    private func checkFirstFeeding(for user: User) {
        let achievements = persistence.getAchievements(for: user.id)
        if achievements.contains(where: {
            $0.achievementType == AchievementType.firstFeeding.rawValue
        }) {
            return  // Already unlocked
        }

        let feedings = persistence.getPetFeedings(for: user.id)
        if feedings.count > 0 {
            unlockAchievement(.firstFeeding, for: user)
        }
    }

    private func checkPetCaretaker(for user: User) {
        // Check for 7-day streak
        let streaks = persistence.getStreaks(for: user.id, type: .gratitude)
        if let streak = streaks.first, streak.currentCount >= 7 {
            let achievements = persistence.getAchievements(for: user.id)
            if !achievements.contains(where: {
                $0.achievementType == AchievementType.petCaretaker.rawValue
            }) {
                unlockAchievement(.petCaretaker, for: user)
            }
        }
    }

    private func checkMoodTracker(for user: User) {
        let checkIns = persistence.getMoodCheckIns(for: user.id)
        if checkIns.count >= 50 {
            let achievements = persistence.getAchievements(for: user.id)
            if !achievements.contains(where: {
                $0.achievementType == AchievementType.moodTracker.rawValue
            }) {
                unlockAchievement(.moodTracker, for: user)
            }
        }
    }

    private func checkIncidentLogger(for user: User) {
        let incidents = persistence.getIncidents(for: user.id)
        if incidents.count >= 10 {
            let achievements = persistence.getAchievements(for: user.id)
            if !achievements.contains(where: {
                $0.achievementType == AchievementType.incidentLogger.rawValue
            }) {
                unlockAchievement(.incidentLogger, for: user)
            }
        }
    }

    func unlockAchievement(_ type: AchievementType, for user: User) {
        var updatedUser = user
        let achievement = Achievement(
            achievementType: type.rawValue,
            unlockedAt: Date(),
            pointsRewarded: 50,
            userId: user.id
        )

        updatedUser.achievementIds.append(achievement.id)

        addPoints(50, source: .achievement, sourceId: achievement.id, for: updatedUser)

        persistence.saveAchievement(achievement)
        persistence.saveUser(updatedUser)

        DispatchQueue.main.async {
            HapticService.shared.playCelebration()
        }
    }

    // MARK: - Daily Quests

    func generateDailyQuests(for user: User) {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let tomorrow = calendar.date(byAdding: Calendar.Component.day, value: 1, to: today)!

        // Check if quests already exist for today
        let existingQuests = persistence.getDailyQuests(for: user.id)
        if existingQuests.contains(where: { $0.expiresAt ?? Date.distantPast >= today }) {
            return  // Quests already generated
        }

        // Create daily quests
        let quests: [(QuestType, String, Int64, Int64)] = [
            (.feedPet, "Feed your pet all meals today", 4, 100),
            (.moodCheckIn, "Complete 3 mood check-ins", 3, 20),
            (.practiceTechnique, "Practice a technique", 1, 25),
            (.logMood, "Log your mood", 1, 5),
        ]

        var updatedUser = user
        for (type, description, target, points) in quests {
            let quest = DailyQuest(
                questType: type.rawValue,
                descriptionText: description,
                targetValue: target,
                currentValue: 0,
                completed: false,
                expiresAt: tomorrow,
                pointsReward: points,
                userId: user.id
            )

            updatedUser.dailyQuestIds.append(quest.id)
            persistence.saveDailyQuest(quest)
        }

        persistence.saveUser(updatedUser)
    }
}
