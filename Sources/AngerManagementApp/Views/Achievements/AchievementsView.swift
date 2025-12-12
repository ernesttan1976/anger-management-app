import SwiftUI

struct AchievementsView: View {
    @EnvironmentObject var appState: AppState
    @State private var achievements: [Achievement] = []
    private let persistence = PersistenceController.shared

    var body: some View {
        let scrollView = ScrollView {
            LazyVGrid(columns: [GridItem(GridItem.Size.flexible()), GridItem(GridItem.Size.flexible())], spacing: 20) {
                ForEach(AchievementType.allCases, id: \.self) { type in
                    AchievementCard(
                        type: type,
                        isUnlocked: achievements.contains {
                            $0.achievementType == type.rawValue
                        }
                    )
                }
            }
            .padding()
        }
        .background(
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                startPoint: UnitPoint.topLeading,
                endPoint: UnitPoint.bottomTrailing
            )
            .ignoresSafeArea()
        )
        .navigationTitle("Achievements")
        let withOnAppear = scrollView.onAppear {
            loadAchievements()
        }
        return NavigationView {
            withOnAppear
        }
    }

    private func loadAchievements() {
        guard let user = appState.currentUser else { return }
        achievements = persistence.getAchievements(for: user.id)
    }
}

struct AchievementCard: View {
    let type: AchievementType
    let isUnlocked: Bool

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: isUnlocked ? "trophy.fill" : "trophy")
                .font(Font.system(size: 40))
                .foregroundColor(isUnlocked ? Color.yellow : Color.gray)

            Text(type.displayName)
                .font(Font.headline)
                .multilineTextAlignment(TextAlignment.center)

            Text(type.description)
                .font(Font.caption)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .lineLimit(2)
        }
        .frame(maxWidth: CGFloat.infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(isUnlocked ? Color.yellow.opacity(0.2) : Color.gray.opacity(0.1))
        )
        .overlay(alignment: Alignment.center) {
            RoundedRectangle(cornerRadius: 15)
                .stroke(isUnlocked ? Color.yellow : Color.clear, lineWidth: 2)
        }
    }
}
