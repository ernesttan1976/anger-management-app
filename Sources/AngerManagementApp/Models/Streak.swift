import Foundation

struct Streak: Codable, Identifiable {
    var id: UUID
    var streakType: String?
    var currentCount: Int64
    var lastActivityDate: Date?
    var longestCount: Int64
    var userId: UUID?

    init(
        id: UUID = UUID(), streakType: String? = nil, currentCount: Int64 = 0,
        lastActivityDate: Date? = nil, longestCount: Int64 = 0, userId: UUID? = nil
    ) {
        self.id = id
        self.streakType = streakType
        self.currentCount = currentCount
        self.lastActivityDate = lastActivityDate
        self.longestCount = longestCount
        self.userId = userId
    }
}

enum StreakType: String, CaseIterable, Codable {
    case gratitude = "gratitude"
    case checkin = "checkin"
    case incidentFree = "incident_free"
    case technique = "technique"
}
