import Foundation

struct AppData: Codable {
    var users: [User] = []
    var pets: [Pet] = []
    var achievements: [Achievement] = []
    var incidents: [Incident] = []
    var moodCheckIns: [MoodCheckIn] = []
    var streaks: [Streak] = []
    var techniques: [Technique] = []
    var techniqueSessions: [TechniqueSession] = []
    var dailyQuests: [DailyQuest] = []
    var petFeedings: [PetFeeding] = []
    var pointsHistory: [PointsHistory] = []
    var aiSuggestions: [AISuggestion] = []
}

class PersistenceController {
    static let shared = PersistenceController()

    private let fileName = "app_data.json"
    private var appData = AppData()
    private let queue: DispatchQueue = DispatchQueue(
        label: "com.angermanagementapp.persistence", attributes: DispatchQueue.Attributes.concurrent)

    private var fileURL: URL {
        FileManager.default.urls(for: FileManager.SearchPathDirectory.documentDirectory, in: FileManager.SearchPathDomainMask.userDomainMask)[0]
            .appendingPathComponent(fileName)
    }

    private init() {
        loadData()
    }

    // MARK: - Data Loading

    func loadData() {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }

            if let data = try? Data(contentsOf: self.fileURL),
                let decoded = try? JSONDecoder().decode(AppData.self, from: data)
            {
                self.appData = decoded
            } else {
                // Initialize with default user if no data exists
                let defaultUser = User()
                self.appData.users = [defaultUser]
            }
        }
    }

    func saveData() {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }

            if let encoded = try? JSONEncoder().encode(self.appData) {
                try? encoded.write(to: self.fileURL)
            }
        }
    }

    // MARK: - User Operations

    func getCurrentUser() -> User? {
        return queue.sync {
            return appData.users.first
        }
    }

    func saveUser(_ user: User) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.users.firstIndex(where: { $0.id == user.id }) {
                self.appData.users[index] = user
            } else {
                self.appData.users.append(user)
            }
            self.saveData()
        }
    }

    // MARK: - Pet Operations

    func getPets(for userId: UUID) -> [Pet] {
        return queue.sync {
            return appData.pets.filter { $0.userId == userId }
        }
    }

    func getActivePet(for userId: UUID) -> Pet? {
        return queue.sync {
            return appData.pets.first { $0.userId == userId && $0.isActive }
        }
    }

    func savePet(_ pet: Pet) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.pets.firstIndex(where: { $0.id == pet.id }) {
                self.appData.pets[index] = pet
            } else {
                self.appData.pets.append(pet)
            }
            self.saveData()
        }
    }

    // MARK: - Achievement Operations

    func getAchievements(for userId: UUID) -> [Achievement] {
        return queue.sync {
            return appData.achievements.filter { $0.userId == userId }
        }
    }

    func saveAchievement(_ achievement: Achievement) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.achievements.firstIndex(where: { $0.id == achievement.id })
            {
                self.appData.achievements[index] = achievement
            } else {
                self.appData.achievements.append(achievement)
            }
            self.saveData()
        }
    }

    // MARK: - Incident Operations

    func getIncidents(for userId: UUID) -> [Incident] {
        return queue.sync {
            return appData.incidents.filter { $0.userId == userId }
        }
    }

    func saveIncident(_ incident: Incident) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.incidents.firstIndex(where: { $0.id == incident.id }) {
                self.appData.incidents[index] = incident
            } else {
                self.appData.incidents.append(incident)
            }
            self.saveData()
        }
    }

    // MARK: - MoodCheckIn Operations

    func getMoodCheckIns(for userId: UUID) -> [MoodCheckIn] {
        return queue.sync {
            return appData.moodCheckIns.filter { $0.userId == userId }
        }
    }

    func saveMoodCheckIn(_ checkIn: MoodCheckIn) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.moodCheckIns.firstIndex(where: { $0.id == checkIn.id }) {
                self.appData.moodCheckIns[index] = checkIn
            } else {
                self.appData.moodCheckIns.append(checkIn)
            }
            self.saveData()
        }
    }

    // MARK: - Streak Operations

    func getStreaks(for userId: UUID, type: StreakType? = nil) -> [Streak] {
        return queue.sync {
            var streaks = appData.streaks.filter { $0.userId == userId }
            if let type = type {
                streaks = streaks.filter { $0.streakType == type.rawValue }
            }
            return streaks
        }
    }

    func saveStreak(_ streak: Streak) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.streaks.firstIndex(where: { $0.id == streak.id }) {
                self.appData.streaks[index] = streak
            } else {
                self.appData.streaks.append(streak)
            }
            self.saveData()
        }
    }

    // MARK: - Technique Operations

    func getTechniques() -> [Technique] {
        return queue.sync {
            return appData.techniques
        }
    }

    func saveTechnique(_ technique: Technique) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.techniques.firstIndex(where: { $0.id == technique.id }) {
                self.appData.techniques[index] = technique
            } else {
                self.appData.techniques.append(technique)
            }
            self.saveData()
        }
    }

    // MARK: - TechniqueSession Operations

    func getTechniqueSessions(for userId: UUID) -> [TechniqueSession] {
        return queue.sync {
            return appData.techniqueSessions.filter { $0.userId == userId }
        }
    }

    func saveTechniqueSession(_ session: TechniqueSession) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.techniqueSessions.firstIndex(where: { $0.id == session.id })
            {
                self.appData.techniqueSessions[index] = session
            } else {
                self.appData.techniqueSessions.append(session)
            }
            self.saveData()
        }
    }

    // MARK: - DailyQuest Operations

    func getDailyQuests(for userId: UUID) -> [DailyQuest] {
        return queue.sync {
            return appData.dailyQuests.filter { $0.userId == userId }
        }
    }

    func saveDailyQuest(_ quest: DailyQuest) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.dailyQuests.firstIndex(where: { $0.id == quest.id }) {
                self.appData.dailyQuests[index] = quest
            } else {
                self.appData.dailyQuests.append(quest)
            }
            self.saveData()
        }
    }

    // MARK: - PetFeeding Operations

    func getPetFeedings(for userId: UUID) -> [PetFeeding] {
        return queue.sync {
            return appData.petFeedings.filter { $0.userId == userId }
        }
    }

    func savePetFeeding(_ feeding: PetFeeding) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.petFeedings.firstIndex(where: { $0.id == feeding.id }) {
                self.appData.petFeedings[index] = feeding
            } else {
                self.appData.petFeedings.append(feeding)
            }
            self.saveData()
        }
    }

    // MARK: - PointsHistory Operations

    func getPointsHistory(for userId: UUID) -> [PointsHistory] {
        return queue.sync {
            return appData.pointsHistory.filter { $0.userId == userId }
        }
    }

    func savePointsHistory(_ history: PointsHistory) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.pointsHistory.firstIndex(where: { $0.id == history.id }) {
                self.appData.pointsHistory[index] = history
            } else {
                self.appData.pointsHistory.append(history)
            }
            self.saveData()
        }
    }

    // MARK: - AISuggestion Operations

    func getAISuggestions(for userId: UUID) -> [AISuggestion] {
        return queue.sync {
            return appData.aiSuggestions.filter { $0.userId == userId }
        }
    }

    func saveAISuggestion(_ suggestion: AISuggestion) {
        queue.async(flags: DispatchWorkItemFlags.barrier) { [weak self] in
            guard let self = self else { return }
            if let index = self.appData.aiSuggestions.firstIndex(where: { $0.id == suggestion.id })
            {
                self.appData.aiSuggestions[index] = suggestion
            } else {
                self.appData.aiSuggestions.append(suggestion)
            }
            self.saveData()
        }
    }

    // MARK: - Preview Support

    static var preview: PersistenceController = {
        let controller = PersistenceController()
        let user = User()
        controller.saveUser(user)
        return controller
    }()
}
