import SwiftUI

struct MoodCheckInView: View {
    @EnvironmentObject var appState: AppState
    @State private var moodScore: Double = 5
    @State private var notes: String = ""
    @State private var showSuccess = false
    @State private var pointsEarned = 0
    @StateObject private var viewModel = MoodCheckInViewModel()
    private let persistence = PersistenceController.shared

    var body: some View {
        let scrollView = ScrollView {
                VStack(spacing: 30) {
                    Text("How do you feel?")
                        .font(Font.title)
                        .fontWeight(Font.Weight.bold)
                        .padding(Edge.Set.top)

                    // Mood Slider
                    VStack(spacing: 20) {
                        // Emoji Display
                        Text(moodEmoji)
                            .font(Font.system(size: 80))
                            .animation(
                                Animation.spring(response: 0.3, dampingFraction: 0.6),
                                value: moodScore)

                        // Slider
                        VStack(spacing: 10) {
                            Slider(value: $moodScore, in: 1...10, step: 1)
                                .tint(moodColor)
                                .onChange(of: moodScore) {
                                    HapticService.shared.playSelection()
                                }

                            HStack {
                                Text("1")
                                    .font(Font.caption)
                                    .foregroundColor(Color.secondary)
                                Spacer()
                                Text("\(Int(moodScore))")
                                    .font(Font.title2)
                                    .fontWeight(Font.Weight.bold)
                                    .foregroundColor(moodColor)
                                Spacer()
                                Text("10")
                                    .font(Font.caption)
                                    .foregroundColor(Color.secondary)
                            }
                        }
                        .padding()
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(15)
                    }
                    .padding()

                    // Notes (Optional)
                    VStack(alignment: HorizontalAlignment.leading, spacing: 8) {
                        Text("Notes (Optional)")
                            .font(Font.headline)

                        TextField("How are you feeling today?", text: $notes, axis: Axis.vertical)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .lineLimit(3...6)
                    }
                    .padding(Edge.Set.horizontal)

                    // Submit Button
                    Button(action: {
                        saveMoodCheckIn()
                    }) {
                        HStack {
                            Image(systemName: "heart.fill")
                            Text("Save Mood")
                        }
                        .font(Font.headline)
                        .foregroundColor(Color.white)
                        .frame(maxWidth: CGFloat.infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [moodColor, moodColor.opacity(0.8)],
                                startPoint: UnitPoint.leading,
                                endPoint: UnitPoint.trailing
                            )
                        )
                        .cornerRadius(15)
                    }
                    .padding(Edge.Set.horizontal)

                    // Success Message
                    if showSuccess {
                        VStack(spacing: 10) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(Font.system(size: 50))
                                .foregroundColor(Color.green)

                            Text("Mood Saved!")
                                .font(Font.headline)

                            if pointsEarned > 0 {
                                Text("+\(pointsEarned) points!")
                                    .font(Font.subheadline)
                                    .foregroundColor(Color.green)
                            }
                        }
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(15)
                        .padding(Edge.Set.horizontal)
                        .transition(AnyTransition.scale.combined(with: AnyTransition.opacity))
                    }

                    Spacer()
                }
            }
            .background(
                LinearGradient(
                    colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                    startPoint: UnitPoint.topLeading,
                    endPoint: UnitPoint.bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Mood Check-in")
        return NavigationView {
            scrollView
        }
    }

    private var moodEmoji: String {
        switch Int(moodScore) {
        case 1...2: return "😢"
        case 3...4: return "😕"
        case 5...6: return "😐"
        case 7...8: return "🙂"
        case 9...10: return "😊"
        default: return "😐"
        }
    }

    private var moodColor: Color {
        switch Int(moodScore) {
        case 1...3: return Color.red
        case 4...6: return Color.orange
        case 7...8: return Color.yellow
        case 9...10: return Color.green
        default: return Color.gray
        }
    }

    private func saveMoodCheckIn() {
        guard let user = appState.currentUser else { return }

        viewModel.saveMoodCheckIn(
            score: Int(moodScore), notes: notes.isEmpty ? nil : notes, user: user)

        // Check for mood improvement bonus
        checkMoodImprovementBonus(user: user, newScore: Int(moodScore))

        // Check achievements
        GamificationService.shared.checkAchievements(for: user)

        // Reload user data
        if let updatedUser = persistence.getCurrentUser() {
            appState.currentUser = updatedUser
            appState.totalXP = Int(updatedUser.totalXP)
            appState.level = Int(updatedUser.level)
            appState.currentStreak = Int(updatedUser.currentStreak)
        }

        // Haptic feedback
        #if !SKIP
            HapticService.shared.playNotification(type: .success)
        #endif

        // Show success
        withAnimation {
            showSuccess = true
            pointsEarned = 5
        }

        // Reset after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation {
                showSuccess = false
                moodScore = 5
                notes = ""
            }
        }
    }

    private func checkMoodImprovementBonus(user: User, newScore: Int) {
        let checkIns = persistence.getMoodCheckIns(for: user.id)
            .sorted { $0.timestamp > $1.timestamp }

        if checkIns.count >= 2,
            let previousScore = checkIns.last?.moodScore,
            newScore > Int(previousScore)
        {
            // Mood improved - bonus points
            GamificationService.shared.addPoints(
                25,
                source: .checkin,
                for: user
            )
            pointsEarned += 25
        }
    }

    private func getTimeOfDay() -> String {
        let hour = Calendar.current.component(Calendar.Component.hour, from: Date())
        switch hour {
        case 6..<12: return "morning"
        case 12..<18: return "afternoon"
        case 18..<22: return "evening"
        default: return "night"
        }
    }
}
