import SwiftUI

struct FeedingInterfaceView: View {
    @Environment(\.dismiss) var dismiss: DismissAction
    @EnvironmentObject var appState: AppState
    @State private var selectedPhrase = ""
    @State private var gratitudePhrases = [
        "I'm grateful for...",
        "I appreciate...",
        "I'm thankful for...",
        "I love that...",
    ]
    @State private var completedPhrases: Set<Int> = []
    @State private var pointsEarned = 0
    @State private var showPointsPopup = false

    private let persistence = PersistenceController.shared

    var body: some View {
        let content = VStack(spacing: 30) {
                Text("Feed Your Pet with Gratitude")
                    .font(Font.title2)
                    .fontWeight(Font.Weight.semibold)
                    .padding(Edge.Set.top)

                // Gratitude Phrases
                VStack(spacing: 15) {
                    ForEach(0..<gratitudePhrases.count, id: \.self) { index in
                        GratitudeButton(
                            phrase: gratitudePhrases[index],
                            isCompleted: completedPhrases.contains(index),
                            action: {
                                completePhrase(at: index)
                            }
                        )
                    }
                }
                .padding()

                // Points Display
                if showPointsPopup {
                    Text("+\(pointsEarned) points!")
                        .font(Font.title)
                        .fontWeight(Font.Weight.bold)
                        .foregroundColor(Color.green)
                        .transition(AnyTransition.scale.combined(with: AnyTransition.opacity))
                }

                Spacer()

                // Complete Button
                if completedPhrases.count == gratitudePhrases.count {
                    Button(action: {
                        completeFeeding()
                    }) {
                        Text("Complete Feeding")
                            .font(Font.headline)
                            .foregroundColor(Color.white)
                            .frame(maxWidth: CGFloat.infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(15)
                    }
                    .padding()
                }
            }
            .navigationTitle("Gratitude Feeding")
            #if os(iOS)
                .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
            .toolbar {
                #if os(iOS)
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            dismiss()
                        }
                    }
                #else
                    ToolbarItem(placement: ToolbarItemPlacement.primaryAction) {
                        Button("Done") {
                            dismiss()
                        }
                    }
                #endif
            }
        return NavigationView {
            content
        }
    }

    private func completePhrase(at index: Int) {
        guard !completedPhrases.contains(index) else { return }

        completedPhrases.insert(index)
        let points = Int.random(in: 10...15)
        pointsEarned += points

        // Haptic feedback
        #if !SKIP
            HapticService.shared.playImpact(style: .medium)
        #endif

        // Show points popup
        withAnimation {
            showPointsPopup = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            withAnimation {
                showPointsPopup = false
            }
        }
    }

    private func completeFeeding() {
        guard let user = appState.currentUser,
            var pet = appState.currentPet
        else { return }

        // Calculate total points
        let basePoints = pointsEarned
        let bonusPoints = completedPhrases.count == gratitudePhrases.count ? 25 : 0
        let totalPoints = basePoints + bonusPoints

        // Create feeding record
        let feeding = PetFeeding(
            pointsEarned: Int64(totalPoints),
            happinessGained: 10,
            petId: pet.id,
            userId: user.id
        )

        // Update pet happiness
        pet.happinessLevel = min(100, pet.happinessLevel + 10)
        pet.lastFedAt = Date()
        pet.bondLevel = min(100, pet.bondLevel + 1)
        pet.feedingIds.append(feeding.id)

        // Add points
        GamificationService.shared.addPoints(
            totalPoints,
            source: .gratitude,
            sourceId: feeding.id,
            for: user
        )

        // Update streak
        GamificationService.shared.updateStreak(type: .gratitude, for: user)

        // Check achievements
        GamificationService.shared.checkAchievements(for: user)

        // Save
        persistence.savePetFeeding(feeding)
        persistence.savePet(pet)
        persistence.saveUser(user)

        // Reload user data
        if let updatedUser = persistence.getCurrentUser() {
            appState.currentUser = updatedUser
            appState.totalXP = Int(updatedUser.totalXP)
            appState.level = Int(updatedUser.level)
        }
        appState.currentPet = pet

        // Haptic celebration
        HapticService.shared.playCelebration()

        dismiss()
    }
}

struct GratitudeButton: View {
    let phrase: String
    let isCompleted: Bool
    let action: () -> Void

    @State private var scale: CGFloat = 1.0

    var body: some View {
        Button(action: {
            withAnimation(Animation.spring(response: 0.3, dampingFraction: 0.6)) {
                scale = 0.95
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(Animation.spring(response: 0.3, dampingFraction: 0.6)) {
                    scale = 1.0
                }
                action()
            }
        }) {
            HStack {
                Text(phrase)
                    .font(Font.headline)
                    .foregroundColor(isCompleted ? Color.white : Color.primary)

                Spacer()

                if isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(Color.white)
                }
            }
            .padding()
            .background(
                isCompleted
                    ? LinearGradient(
                        colors: [Color.green, Color.mint], startPoint: UnitPoint.leading,
                        endPoint: UnitPoint.trailing
                    )
                    : LinearGradient(
                        colors: [Color.white, Color.gray.opacity(0.1)],
                        startPoint: UnitPoint.leading,
                        endPoint: UnitPoint.trailing)
            )
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isCompleted ? Color.clear : Color.gray.opacity(0.3), lineWidth: 1)
            )
        }
        .scaleEffect(scale)
        .disabled(isCompleted as Bool)
    }
}
