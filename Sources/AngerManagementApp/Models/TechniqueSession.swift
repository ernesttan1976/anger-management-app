import Foundation

struct TechniqueSession: Codable, Identifiable {
    var id: UUID
    var timestamp: Date
    var durationSeconds: Int64
    var successRating: Int64
    var pointsEarned: Int64
    var techniqueId: UUID?
    var userId: UUID?

    init(
        id: UUID = UUID(), timestamp: Date = Date(), durationSeconds: Int64 = 0,
        successRating: Int64 = 0, pointsEarned: Int64 = 0, techniqueId: UUID? = nil,
        userId: UUID? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.durationSeconds = durationSeconds
        self.successRating = successRating
        self.pointsEarned = pointsEarned
        self.techniqueId = techniqueId
        self.userId = userId
    }
}
