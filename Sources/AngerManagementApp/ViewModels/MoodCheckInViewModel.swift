import Foundation

class MoodCheckInViewModel: ObservableObject {
    private let persistence = PersistenceController.shared

    func saveMoodCheckIn(score: Int, notes: String?, user: User) {
        var updatedUser = user
        let checkIn = MoodCheckIn(
            moodScore: Int64(score),
            notes: notes,
            pointsEarned: 5,
            userId: user.id
        )

        updatedUser.moodCheckInIds.append(checkIn.id)

        GamificationService.shared.addPoints(
            5, source: .checkin, sourceId: checkIn.id, for: updatedUser)
        GamificationService.shared.updateStreak(type: .checkin, for: updatedUser)

        persistence.saveMoodCheckIn(checkIn)
        persistence.saveUser(updatedUser)
    }
}
