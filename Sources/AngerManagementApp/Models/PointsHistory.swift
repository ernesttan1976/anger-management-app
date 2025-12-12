import Foundation

struct PointsHistory: Codable, Identifiable {
    var id: UUID
    var pointsAmount: Int64
    var sourceType: String?
    var sourceId: UUID?
    var timestamp: Date
    var multiplier: Double
    var userId: UUID?

    init(
        id: UUID = UUID(), pointsAmount: Int64 = 0, sourceType: String? = nil,
        sourceId: UUID? = nil, timestamp: Date = Date(), multiplier: Double = 1.0,
        userId: UUID? = nil
    ) {
        self.id = id
        self.pointsAmount = pointsAmount
        self.sourceType = sourceType
        self.sourceId = sourceId
        self.timestamp = timestamp
        self.multiplier = multiplier
        self.userId = userId
    }
}

enum PointsSourceType: String, CaseIterable, Codable {
    case gratitude = "gratitude"
    case checkin = "checkin"
    case incident = "incident"
    case technique = "technique"
    case achievement = "achievement"
    case quest = "quest"
    case combo = "combo"
}
