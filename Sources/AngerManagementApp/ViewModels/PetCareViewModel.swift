import Foundation
import SwiftUI

class PetCareViewModel: ObservableObject {
    @Published var currentPet: Pet?
    private let persistence = PersistenceController.shared

    func loadPet(user: User?) {
        guard let user = user else { return }

        if let pet = persistence.getActivePet(for: user.id) {
            self.currentPet = pet
        }
    }

    func feedPet(pet: Pet, user: User, points: Int) {
        var updatedPet = pet
        var updatedUser = user

        let feeding = PetFeeding(
            pointsEarned: Int64(points),
            happinessGained: 10,
            petId: pet.id,
            userId: user.id
        )

        updatedPet.happinessLevel = min(100, updatedPet.happinessLevel + 10)
        updatedPet.lastFedAt = Date()
        updatedPet.bondLevel = min(100, updatedPet.bondLevel + 1)
        updatedPet.feedingIds.append(feeding.id)

        updatedUser.petIds.append(updatedPet.id)

        GamificationService.shared.addPoints(
            points,
            source: .gratitude,
            sourceId: feeding.id,
            for: updatedUser
        )

        GamificationService.shared.updateStreak(type: .gratitude, for: updatedUser)

        persistence.savePetFeeding(feeding)
        persistence.savePet(updatedPet)
        persistence.saveUser(updatedUser)

        self.currentPet = updatedPet
    }
}
