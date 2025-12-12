import Foundation

struct Pet: Codable, Identifiable {
    var id: UUID
    var petType: String?
    var name: String?
    var happinessLevel: Int64
    var bondLevel: Int64
    var lastFedAt: Date?
    var createdAt: Date
    var unlockedAt: Date?
    var isActive: Bool
    var userId: UUID?
    var feedingIds: [UUID]

    init(
        id: UUID = UUID(), petType: String? = nil, name: String? = nil, happinessLevel: Int64 = 50,
        bondLevel: Int64 = 0, lastFedAt: Date? = nil, createdAt: Date = Date(),
        unlockedAt: Date? = nil, isActive: Bool = false, userId: UUID? = nil,
        feedingIds: [UUID] = []
    ) {
        self.id = id
        self.petType = petType
        self.name = name
        self.happinessLevel = happinessLevel
        self.bondLevel = bondLevel
        self.lastFedAt = lastFedAt
        self.createdAt = createdAt
        self.unlockedAt = unlockedAt
        self.isActive = isActive
        self.userId = userId
        self.feedingIds = feedingIds
    }
}

enum PetType: String, CaseIterable, Codable {
    case cat = "cat"
    case dog = "dog"
    case hamster = "hamster"
    case parrot = "parrot"
    case rabbit = "rabbit"
    case turtle = "turtle"
    case fish = "fish"

    var displayName: String {
        switch self {
        case .cat: return "Cat"
        case .dog: return "Dog"
        case .hamster: return "Hamster"
        case .parrot: return "Parrot"
        case .rabbit: return "Rabbit"
        case .turtle: return "Turtle"
        case .fish: return "Fish"
        }
    }

    var unlockLevel: Int {
        switch self {
        case .cat, .dog, .hamster, .parrot: return 1
        case .rabbit: return 10
        case .turtle: return 15
        case .fish: return 20
        }
    }
}
