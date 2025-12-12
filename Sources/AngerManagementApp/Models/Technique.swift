import Foundation

struct Technique: Codable, Identifiable {
    var id: UUID
    var name: String?
    var descriptionText: String?
    var category: String?
    var steps: [String]
    var unlockLevel: Int64
    var durationMinutes: Int64
    var type: String?
    var sessionIds: [UUID]

    init(
        id: UUID = UUID(), name: String? = nil, descriptionText: String? = nil,
        category: String? = nil, steps: [String] = [], unlockLevel: Int64 = 0,
        durationMinutes: Int64 = 0, type: String? = nil, sessionIds: [UUID] = []
    ) {
        self.id = id
        self.name = name
        self.descriptionText = descriptionText
        self.category = category
        self.steps = steps
        self.unlockLevel = unlockLevel
        self.durationMinutes = durationMinutes
        self.type = type
        self.sessionIds = sessionIds
    }
}

enum TechniqueType: String, CaseIterable, Codable {
    case breathing = "breathing"
    case vibration = "vibration"
    case movement = "movement"
    case grounding = "grounding"
    case relaxation = "relaxation"
    case mindfulness = "mindfulness"
    case journaling = "journaling"
    case petting = "petting"
    case reframing = "reframing"
}
