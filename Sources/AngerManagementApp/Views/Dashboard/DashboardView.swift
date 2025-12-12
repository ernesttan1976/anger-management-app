import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = DashboardViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // XP and Level Display
                    XPDisplayView()
                        .padding()

                    // Streak Counter
                    StreakCounterView()
                        .padding(Edge.Set.horizontal)

                    // Daily Quests
                    DailyQuestsView()
                        .padding(Edge.Set.horizontal)

                    // Quick Actions
                    QuickActionsView()
                        .padding(Edge.Set.horizontal)

                    // Recent Activity
                    RecentActivityView()
                        .padding(Edge.Set.horizontal)
                }
                .padding(Edge.Set.vertical)
            }
            .background(
                LinearGradient(
                    colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                    startPoint: UnitPoint.topLeading,
                    endPoint: UnitPoint.bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Dashboard")
            .onAppear {
                viewModel.loadData(user: appState.currentUser)
            }
        }
    }
}

struct XPDisplayView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        VStack(spacing: 15) {
            HStack {
                VStack(alignment: HorizontalAlignment.leading) {
                    Text("Level \(appState.level)")
                        .font(Font.title)
                        .fontWeight(Font.Weight.bold)

                    Text("\(appState.totalXP) XP")
                        .font(Font.headline)
                        .foregroundColor(Color.secondary)
                }

                Spacer()

                // Level badge
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.blue, Color.purple],
                                startPoint: UnitPoint.topLeading,
                                endPoint: UnitPoint.bottomTrailing
                            )
                        )
                        .frame(width: 80, height: 80)

                    Text("\(appState.level)")
                        .font(Font.title)
                        .fontWeight(Font.Weight.bold)
                        .foregroundColor(Color.white)
                }
            }

            // XP Bar
            GeometryReader { geometry in
                ZStack(alignment: Alignment.leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.2))

                    RoundedRectangle(cornerRadius: 10)
                        .fill(
                            LinearGradient(
                                colors: [Color.blue, Color.purple],
                                startPoint: UnitPoint.leading,
                                endPoint: UnitPoint.trailing
                            )
                        )
                        .frame(width: geometry.size.width * xpProgress)
                        .animation(
                            Animation.spring(response: 0.5, dampingFraction: 0.8), value: xpProgress
                        )
                }
            }
            .frame(height: 20)

            Text("\(xpUntilNextLevel) XP until Level \(appState.level + 1)")
                .font(Font.caption)
                .foregroundColor(Color.secondary)
        }
        .padding()
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
    }

    private var xpProgress: Double {
        let currentLevelXP = GamificationService.shared.xpRequiredForLevel(appState.level)
        let nextLevelXP = GamificationService.shared.xpRequiredForLevel(appState.level + 1)
        let progress =
            Double(Int64(appState.totalXP) - currentLevelXP) / Double(nextLevelXP - currentLevelXP)
        return min(1.0, max(0.0, progress))
    }

    private var xpUntilNextLevel: Int {
        let nextLevelXP = GamificationService.shared.xpRequiredForLevel(appState.level + 1)
        return max(0, Int(nextLevelXP) - appState.totalXP)
    }
}

struct StreakCounterView: View {
    @EnvironmentObject var appState: AppState
    private let persistence = PersistenceController.shared

    var body: some View {
        HStack(spacing: 20) {
            StreakCard(
                icon: "flame.fill",
                title: "Gratitude",
                count: appState.currentStreak,
                color: Color.orange
            )

            StreakCard(
                icon: "heart.fill",
                title: "Check-ins",
                count: checkInStreak,
                color: Color.pink
            )
        }
    }

    private var checkInStreak: Int {
        guard let user = appState.currentUser else { return 0 }
        let streaks = persistence.getStreaks(for: user.id, type: .checkin)
        return Int(streaks.first?.currentCount ?? 0)
    }
}

struct StreakCard: View {
    let icon: String
    let title: String
    let count: Int
    let color: Color

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(Font.system(size: 30))
                .foregroundColor(color)

            Text("\(count)")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            Text(title)
                .font(Font.caption)
                .foregroundColor(Color.secondary)
        }
        .frame(maxWidth: CGFloat.infinity)
        .padding()
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
    }
}

struct QuickActionsView: View {
    var body: some View {
        VStack(alignment: HorizontalAlignment.leading, spacing: 15) {
            Text("Quick Actions")
                .font(Font.headline)
                .padding(Edge.Set.horizontal)

            HStack(spacing: 15) {
                QuickActionButton(
                    icon: "pawprint.fill",
                    title: "Feed Pet",
                    color: Color.pink
                )

                QuickActionButton(
                    icon: "heart.fill",
                    title: "Mood",
                    color: Color.red
                )

                QuickActionButton(
                    icon: "brain.head.profile",
                    title: "Techniques",
                    color: Color.blue
                )
            }
            .padding(Edge.Set.horizontal)
        }
    }
}

struct QuickActionButton: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        Button(action: {
            // Navigate to action
        }) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(Font.system(size: 30))
                    .foregroundColor(color)

                Text(title)
                    .font(Font.caption)
                    .foregroundColor(Color.primary)
            }
            .frame(maxWidth: CGFloat.infinity)
            .padding()
            .background(Color.white.opacity(0.8))
            .cornerRadius(15)
        }
    }
}

struct DailyQuestsView: View {
    @EnvironmentObject var appState: AppState
    @State private var quests: [DailyQuest] = []
    private let persistence = PersistenceController.shared

    var body: some View {
        VStack(alignment: HorizontalAlignment.leading, spacing: 15) {
            Text("Daily Quests")
                .font(Font.headline)

            ForEach(quests, id: \.id) { quest in
                DailyQuestRow(quest: quest)
            }
        }
        .padding()
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
        .onAppear {
            loadQuests()
        }
    }

    private func loadQuests() {
        guard let user = appState.currentUser else { return }

        GamificationService.shared.generateDailyQuests(for: user)

        let allQuests = persistence.getDailyQuests(for: user.id)
        let today = Calendar.current.startOfDay(for: Date())
        quests =
            allQuests
            .filter { !$0.completed && ($0.expiresAt ?? Date.distantPast) >= today }
            .sorted { ($0.expiresAt ?? Date.distantPast) < ($1.expiresAt ?? Date.distantPast) }
    }
}

struct DailyQuestRow: View {
    let quest: DailyQuest

    var body: some View {
        HStack {
            Image(systemName: quest.completed ? "checkmark.circle.fill" : "circle")
                .foregroundColor(quest.completed ? Color.green : Color.gray)

            VStack(alignment: HorizontalAlignment.leading, spacing: 4) {
                Text(quest.descriptionText ?? "")
                    .font(Font.subheadline)

                ProgressView(value: Double(quest.currentValue), total: Double(quest.targetValue))
                    .tint(Color.blue)
            }

            Spacer()

            Text("\(quest.pointsReward) pts")
                .font(Font.caption)
                .foregroundColor(Color.secondary)
        }
    }
}

struct RecentActivityView: View {
    var body: some View {
        VStack(alignment: HorizontalAlignment.leading, spacing: 15) {
            Text("Recent Activity")
                .font(Font.headline)

            // Placeholder for recent activity
            Text("No recent activity")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
        }
        .frame(maxWidth: CGFloat.infinity, alignment: Alignment.leading)
        .padding()
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
    }
}

class DashboardViewModel: ObservableObject {
    func loadData(user: User?) {
        // Load dashboard data
    }
}
