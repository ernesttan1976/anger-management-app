import Foundation

struct Incident: Codable, Identifiable {
    var id: UUID
    var timestamp: Date
    var trigger: String?
    var intensity: Int64
    var context: String?
    var techniqueUsed: String?
    var outcome: String?
    var notes: String?
    var pointsEarned: Int64
    var userId: UUID?
    var aiSuggestionIds: [UUID]

    init(
        id: UUID = UUID(), timestamp: Date = Date(), trigger: String? = nil, intensity: Int64 = 0,
        context: String? = nil, techniqueUsed: String? = nil, outcome: String? = nil,
        notes: String? = nil, pointsEarned: Int64 = 0, userId: UUID? = nil,
        aiSuggestionIds: [UUID] = []
    ) {
        self.id = id
        self.timestamp = timestamp
        self.trigger = trigger
        self.intensity = intensity
        self.context = context
        self.techniqueUsed = techniqueUsed
        self.outcome = outcome
        self.notes = notes
        self.pointsEarned = pointsEarned
        self.userId = userId
        self.aiSuggestionIds = aiSuggestionIds
    }
}
