import Foundation

struct DailyQuest: Codable, Identifiable {
    var id: UUID
    var questType: String?
    var descriptionText: String?
    var targetValue: Int64
    var currentValue: Int64
    var completed: Bool
    var expiresAt: Date?
    var pointsReward: Int64
    var userId: UUID?

    init(
        id: UUID = UUID(), questType: String? = nil, descriptionText: String? = nil,
        targetValue: Int64 = 0, currentValue: Int64 = 0, completed: Bool = false,
        expiresAt: Date? = nil, pointsReward: Int64 = 0, userId: UUID? = nil
    ) {
        self.id = id
        self.questType = questType
        self.descriptionText = descriptionText
        self.targetValue = targetValue
        self.currentValue = currentValue
        self.completed = completed
        self.expiresAt = expiresAt
        self.pointsReward = pointsReward
        self.userId = userId
    }
}

enum QuestType: String, CaseIterable, Codable {
    case feedPet = "feed_pet"
    case moodCheckIn = "mood_checkin"
    case practiceTechnique = "practice_technique"
    case logMood = "log_mood"
}
