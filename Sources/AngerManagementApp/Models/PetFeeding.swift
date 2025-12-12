import Foundation

struct PetFeeding: Codable, Identifiable {
    var id: UUID
    var timestamp: Date
    var pointsEarned: Int64
    var treatType: String?
    var happinessGained: Int64
    var petId: UUID?
    var userId: UUID?

    init(
        id: UUID = UUID(), timestamp: Date = Date(), pointsEarned: Int64 = 0,
        treatType: String? = nil, happinessGained: Int64 = 0, petId: UUID? = nil,
        userId: UUID? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.pointsEarned = pointsEarned
        self.treatType = treatType
        self.happinessGained = happinessGained
        self.petId = petId
        self.userId = userId
    }
}
