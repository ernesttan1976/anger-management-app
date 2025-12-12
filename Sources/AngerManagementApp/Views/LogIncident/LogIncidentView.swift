import SwiftUI

struct LogIncidentView: View {
    @Environment(\.dismiss) var dismiss: DismissAction
    @EnvironmentObject var appState: AppState

    @State private var trigger: String = ""
    @State private var intensity: Double = 5
    @State private var context: String = ""
    @State private var techniqueUsed: String = ""
    @State private var outcome: String = ""
    @State private var notes: String = ""
    @State private var showSuccess = false

    private let persistence = PersistenceController.shared

    var body: some View {
        let form = Form {
                Section("Incident Details") {
                    TextField("What triggered this?", text: $trigger)

                    VStack(alignment: HorizontalAlignment.leading, spacing: 8) {
                        Text("Intensity: \(Int(intensity))")
                            .font(Font.headline)

                        Slider(value: $intensity, in: 1...10, step: 1)
                            .tint(intensityColor)
                    }

                    TextField("Context (optional)", text: $context, axis: Axis.vertical)
                        .lineLimit(3...6)
                }

                Section("Response") {
                    TextField("Technique used (optional)", text: $techniqueUsed)

                    Picker("Outcome", selection: $outcome) {
                        Text("Select outcome").tag("")
                        Text("Successful").tag("successful")
                        Text("Partially successful").tag("partial")
                        Text("Unsuccessful").tag("unsuccessful")
                    }

                    TextField("Notes (optional)", text: $notes, axis: Axis.vertical)
                        .lineLimit(3...6)
                }

                if showSuccess {
                    Section {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(Color.green)
                            Text("Incident logged successfully!")
                                .foregroundColor(Color.green)
                        }
                    }
                }
            }
            .navigationTitle("Log Incident")
            #if os(iOS)
                .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
            .toolbar {
                #if os(iOS)
                    ToolbarItem(placement: ToolbarItemPlacement.navigationBarLeading) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }

                    ToolbarItem(placement: ToolbarItemPlacement.navigationBarTrailing) {
                        Button("Save") {
                            saveIncident()
                        }
                        .disabled(trigger.isEmpty)
                    }
                #else
                    ToolbarItem(placement: ToolbarItemPlacement.automatic) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }

                    ToolbarItem(placement: ToolbarItemPlacement.primaryAction) {
                        Button("Save") {
                            saveIncident()
                        }
                        .disabled(trigger.isEmpty)
                    }
                #endif
            }
        return NavigationView {
            form
        }
    }

    private var intensityColor: Color {
        switch Int(intensity) {
        case 1...3: return Color.green
        case 4...6: return Color.yellow
        case 7...8: return Color.orange
        case 9...10: return Color.red
        default: return Color.gray
        }
    }

    private func saveIncident() {
        guard var user = appState.currentUser else { return }

        // Calculate points
        var points = 20  // Base points for logging

        if outcome == "successful" {
            points += 50
        } else if outcome == "partial" {
            points += 25
        } else {
            points += 10  // Even failures get points to encourage honesty
        }

        let incident = Incident(
            trigger: trigger,
            intensity: Int64(intensity),
            context: context.isEmpty ? nil : context,
            techniqueUsed: techniqueUsed.isEmpty ? nil : techniqueUsed,
            outcome: outcome.isEmpty ? nil : outcome,
            notes: notes.isEmpty ? nil : notes,
            pointsEarned: Int64(points),
            userId: user.id
        )

        user.incidentIds.append(incident.id)

        // Add points
        GamificationService.shared.addPoints(
            points,
            source: .incident,
            sourceId: incident.id,
            for: user
        )

        // Update streak if no incident
        if outcome == "successful" {
            GamificationService.shared.updateStreak(type: .incidentFree, for: user)
        }

        // Check achievements
        GamificationService.shared.checkAchievements(for: user)

        // Save
        persistence.saveIncident(incident)
        persistence.saveUser(user)

        // Reload user data
        if let updatedUser = persistence.getCurrentUser() {
            appState.currentUser = updatedUser
            appState.totalXP = Int(updatedUser.totalXP)
            appState.level = Int(updatedUser.level)
        }

        // Haptic feedback
        HapticService.shared.playNotification(type: .success)

        // Show success
        withAnimation {
            showSuccess = true
        }

        // Dismiss after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            dismiss()
        }
    }
}
