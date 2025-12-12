import SwiftUI

struct PetSelectionView: View {
    @Environment(\.dismiss) var dismiss: DismissAction
    @EnvironmentObject var appState: AppState
    @State private var selectedPetType: PetType?

    private let persistence = PersistenceController.shared

    var body: some View {
        let scrollView = ScrollView {
                VStack(spacing: 20) {
                    Text("Choose Your Pet")
                        .font(Font.title)
                        .fontWeight(Font.Weight.bold)
                        .padding()

                    Text("Select a companion to help you on your journey")
                        .font(Font.subheadline)
                        .foregroundColor(Color.secondary)
                        .multilineTextAlignment(TextAlignment.center)
                        .padding(Edge.Set.horizontal)

                    LazyVGrid(
                        columns: [
                            GridItem(GridItem.Size.flexible()), GridItem(GridItem.Size.flexible()),
                        ], spacing: 20
                    ) {
                        ForEach(PetType.allCases.prefix(4), id: \.self) { petType in
                            PetSelectionCard(
                                petType: petType,
                                isSelected: selectedPetType == petType,
                                action: {
                                    selectedPetType = petType
                                }
                            )
                        }
                    }
                    .padding()

                    if let selected = selectedPetType {
                        Button(action: {
                            createPet(type: selected)
                        }) {
                            Text("Adopt \(selected.displayName)")
                                .font(Font.headline)
                                .foregroundColor(Color.white)
                                .frame(maxWidth: CGFloat.infinity)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [Color.pink, Color.purple],
                                        startPoint: UnitPoint.leading,
                                        endPoint: UnitPoint.trailing
                                    )
                                )
                                .cornerRadius(15)
                        }
                        .padding(Edge.Set.horizontal)
                    }
                }
            }
            .navigationTitle("Select Pet")
            #if os(iOS)
                .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
            .toolbar {
                #if os(iOS)
                    ToolbarItem(placement: ToolbarItemPlacement.navigationBarTrailing) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }
                #else
                    ToolbarItem(placement: ToolbarItemPlacement.automatic) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }
                #endif
            }
        return NavigationView {
            scrollView
        }
    }

    private func createPet(type: PetType) {
        guard var user = appState.currentUser else { return }

        let pet = Pet(
            petType: type.rawValue,
            name: type.displayName,
            happinessLevel: 50,
            bondLevel: 0,
            createdAt: Date(),
            unlockedAt: Date(),
            isActive: true,
            userId: user.id
        )

        user.petIds.append(pet.id)

        persistence.savePet(pet)
        persistence.saveUser(user)

        appState.currentPet = pet
        appState.loadCurrentPet(for: user)

        dismiss()
    }
}

struct PetSelectionCard: View {
    let petType: PetType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Text(petEmoji(for: petType))
                    .font(Font.system(size: 60))

                Text(petType.displayName)
                    .font(Font.headline)
                    .foregroundColor(Color.primary)
            }
            .frame(maxWidth: CGFloat.infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(isSelected ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 3)
            )
        }
    }

    private func petEmoji(for type: PetType) -> String {
        switch type {
        case .cat: return "🐱"
        case .dog: return "🐶"
        case .hamster: return "🐹"
        case .parrot: return "🦜"
        default: return "🐾"
        }
    }
}
