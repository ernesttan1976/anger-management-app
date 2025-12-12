import Foundation

struct AISuggestion: Codable, Identifiable {
    var id: UUID
    var suggestionType: String?
    var content: String?
    var provider: String?
    var createdAt: Date
    var followed: Bool
    var pointsEarned: Int64
    var incidentId: UUID?
    var userId: UUID?

    init(
        id: UUID = UUID(), suggestionType: String? = nil, content: String? = nil,
        provider: String? = nil, createdAt: Date = Date(), followed: Bool = false,
        pointsEarned: Int64 = 0, incidentId: UUID? = nil, userId: UUID? = nil
    ) {
        self.id = id
        self.suggestionType = suggestionType
        self.content = content
        self.provider = provider
        self.createdAt = createdAt
        self.followed = followed
        self.pointsEarned = pointsEarned
        self.incidentId = incidentId
        self.userId = userId
    }
}
