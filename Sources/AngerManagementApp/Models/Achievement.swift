import Foundation

struct Achievement: Codable, Identifiable {
    var id: UUID
    var achievementType: String?
    var unlockedAt: Date
    var pointsRewarded: Int64
    var userId: UUID?

    init(
        id: UUID = UUID(), achievementType: String? = nil, unlockedAt: Date = Date(),
        pointsRewarded: Int64 = 0, userId: UUID? = nil
    ) {
        self.id = id
        self.achievementType = achievementType
        self.unlockedAt = unlockedAt
        self.pointsRewarded = pointsRewarded
        self.userId = userId
    }
}

enum AchievementType: String, CaseIterable, Codable {
    case firstFeeding = "first_feeding"
    case petCaretaker = "pet_caretaker"
    case petBond = "pet_bond"
    case techniqueMaster = "technique_master"
    case calmCollector = "calm_collector"
    case moodTracker = "mood_tracker"
    case incidentLogger = "incident_logger"
    case vagusMaster = "vagus_master"
    case groundingGuru = "grounding_guru"
    case calmCompanion = "calm_companion"
    case aiHelper = "ai_helper"

    var displayName: String {
        switch self {
        case .firstFeeding: return "First Feeding"
        case .petCaretaker: return "Pet Caretaker"
        case .petBond: return "Pet Bond"
        case .techniqueMaster: return "Technique Master"
        case .calmCollector: return "Calm Collector"
        case .moodTracker: return "Mood Tracker"
        case .incidentLogger: return "Incident Logger"
        case .vagusMaster: return "Vagus Master"
        case .groundingGuru: return "Grounding Guru"
        case .calmCompanion: return "Calm Companion"
        case .aiHelper: return "AI Helper"
        }
    }

    var description: String {
        switch self {
        case .firstFeeding: return "Complete your first pet feeding"
        case .petCaretaker: return "Feed your pet for 7 consecutive days"
        case .petBond: return "Reach maximum bond level with your pet"
        case .techniqueMaster: return "Master 5 techniques"
        case .calmCollector: return "Reach 1000 total points"
        case .moodTracker: return "Complete 50 mood check-ins"
        case .incidentLogger: return "Log 10 incidents"
        case .vagusMaster: return "Complete 50 vagus nerve exercises"
        case .groundingGuru: return "Complete 30 grounding sessions"
        case .calmCompanion: return "Complete 50 petting sessions"
        case .aiHelper: return "Follow 10 AI suggestions"
        }
    }
}
