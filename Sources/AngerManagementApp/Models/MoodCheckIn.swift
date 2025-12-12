import Foundation

struct MoodCheckIn: Codable, Identifiable {
    var id: UUID
    var timestamp: Date
    var moodScore: Int64
    var notes: String?
    var pointsEarned: Int64
    var timeOfDay: String?
    var userId: UUID?

    init(
        id: UUID = UUID(), timestamp: Date = Date(), moodScore: Int64 = 0, notes: String? = nil,
        pointsEarned: Int64 = 0, timeOfDay: String? = nil, userId: UUID? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.moodScore = moodScore
        self.notes = notes
        self.pointsEarned = pointsEarned
        self.timeOfDay = timeOfDay
        self.userId = userId
    }
}
