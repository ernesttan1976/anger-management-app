import Foundation

struct User: Codable, Identifiable {
    var id: UUID
    var createdAt: Date
    var totalXP: Int64
    var level: Int64
    var currentStreak: Int64
    var longestStreak: Int64
    var calmScore: Int64
    var preferredAIProvider: String?
    var theme: String?
    var unlockedThemes: [String]

    // Relationships (stored as IDs)
    var petIds: [UUID]
    var incidentIds: [UUID]
    var moodCheckInIds: [UUID]
    var techniqueSessionIds: [UUID]
    var achievementIds: [UUID]
    var dailyQuestIds: [UUID]
    var streakIds: [UUID]
    var pointsHistoryIds: [UUID]
    var aiSuggestionIds: [UUID]

    init(
        id: UUID = UUID(), createdAt: Date = Date(), totalXP: Int64 = 0, level: Int64 = 1,
        currentStreak: Int64 = 0, longestStreak: Int64 = 0, calmScore: Int64 = 0,
        preferredAIProvider: String? = nil, theme: String? = nil, unlockedThemes: [String] = []
    ) {
        self.id = id
        self.createdAt = createdAt
        self.totalXP = totalXP
        self.level = level
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
        self.calmScore = calmScore
        self.preferredAIProvider = preferredAIProvider
        self.theme = theme
        self.unlockedThemes = unlockedThemes
        self.petIds = []
        self.incidentIds = []
        self.moodCheckInIds = []
        self.techniqueSessionIds = []
        self.achievementIds = []
        self.dailyQuestIds = []
        self.streakIds = []
        self.pointsHistoryIds = []
        self.aiSuggestionIds = []
    }
}
