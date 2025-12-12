import SwiftUI

struct TechniquesLibraryView: View {
    @State private var selectedCategory: TechniqueCategory? = nil

    var body: some View {
        NavigationView {
            List {
                ForEach(TechniqueCategory.allCases, id: \.self) { category in
                    Section(category.displayName) {
                        ForEach(techniquesForCategory(category), id: \.id) { technique in
                            NavigationLink(destination: techniqueView(for: technique)) {
                                TechniqueRow(technique: technique)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Techniques")
        }
    }

    private func techniquesForCategory(_ category: TechniqueCategory) -> [TechniqueInfo] {
        return TechniqueInfo.allTechniques.filter { $0.category == category }
    }

    @ViewBuilder
    private func techniqueView(for technique: TechniqueInfo) -> some View {
        switch technique.type {
        case .breathing:
            BreathingExerciseView(technique: technique)
        case .vibration:
            VibrationOnChestView()
        case .grounding:
            GroundingView()
        case .relaxation:
            ProgressiveRelaxationView()
        case .mindfulness:
            BodyScanView()
        case .journaling:
            JournalingView()
        case .petting:
            PetPettingView()
        case .reframing:
            CognitiveReframingView()
        case .movement:
            MovementView()
        }
    }
}

struct TechniqueRow: View {
    let technique: TechniqueInfo

    var body: some View {
        HStack {
            Image(systemName: technique.icon)
                .foregroundColor(technique.color)
                .frame(width: 30)

            VStack(alignment: HorizontalAlignment.leading, spacing: 4) {
                Text(technique.name)
                    .font(Font.headline)

                Text(technique.description)
                    .font(Font.caption)
                    .foregroundColor(Color.secondary)
                    .lineLimit(2)
            }

            Spacer()

            if technique.duration > 0 {
                Text("\(technique.duration) min")
                    .font(Font.caption)
                    .foregroundColor(Color.secondary)
            }
        }
        .padding(Edge.Set.vertical, 4)
    }
}

enum TechniqueCategory: String, CaseIterable {
    case breathing = "breathing"
    case vibration = "vibration"
    case grounding = "grounding"
    case relaxation = "relaxation"
    case mindfulness = "mindfulness"
    case journaling = "journaling"
    case movement = "movement"
    case cognitive = "cognitive"

    var displayName: String {
        switch self {
        case .breathing: return "Breathing"
        case .vibration: return "Vibration"
        case .grounding: return "Grounding"
        case .relaxation: return "Relaxation"
        case .mindfulness: return "Mindfulness"
        case .journaling: return "Journaling"
        case .movement: return "Movement"
        case .cognitive: return "Cognitive"
        }
    }
}

struct TechniqueInfo {
    let id: UUID = UUID()
    let name: String
    let description: String
    let category: TechniqueCategory
    let type: TechniqueType
    let duration: Int
    let icon: String
    let color: Color

    static let allTechniques: [TechniqueInfo] = [
        TechniqueInfo(
            name: "Box Breathing",
            description: "4-4-4-4 breathing pattern",
            category: .breathing,
            type: .breathing,
            duration: 5,
            icon: "wind",
            color: .blue
        ),
        TechniqueInfo(
            name: "Phone Vibration on Chest",
            description: "Vagus nerve stimulation",
            category: .vibration,
            type: .vibration,
            duration: 5,
            icon: "iphone.radiowaves.left.and.right",
            color: Color.purple
        ),
        TechniqueInfo(
            name: "5-4-3-2-1 Grounding",
            description: "Grounding technique",
            category: .grounding,
            type: .grounding,
            duration: 5,
            icon: "hand.raised.fill",
            color: .green
        ),
        TechniqueInfo(
            name: "Progressive Muscle Relaxation",
            description: "Tension and release",
            category: .relaxation,
            type: .relaxation,
            duration: 15,
            icon: "figure.stand",
            color: Color.orange
        ),
        TechniqueInfo(
            name: "Body Scan",
            description: "Mindfulness practice",
            category: .mindfulness,
            type: .mindfulness,
            duration: 10,
            icon: "person.fill",
            color: Color.pink
        ),
        TechniqueInfo(
            name: "Journaling",
            description: "Expressive writing",
            category: .journaling,
            type: .journaling,
            duration: 10,
            icon: "pencil",
            color: Color.brown
        ),
        TechniqueInfo(
            name: "Pet Petting",
            description: "Stroke your pet for calming",
            category: .movement,
            type: .petting,
            duration: 2,
            icon: "pawprint.fill",
            color: Color.yellow
        ),
        TechniqueInfo(
            name: "Cognitive Reframing",
            description: "AI-powered perspective shift",
            category: .cognitive,
            type: .reframing,
            duration: 5,
            icon: "brain.head.profile",
            color: Color.indigo
        ),
    ]
}
