import SwiftUI

struct VibrationOnChestView: View {
    @State private var isActive = false
    @State private var selectedPattern: VibrationPattern = .slowPulse
    @State private var duration: Double = 2.0

    var body: some View {
        VStack(spacing: 30) {
            Text("Phone Vibration on Chest")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            Text("Place your phone on your chest and let the vibration help calm you")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding()

            // Pattern Selection
            VStack(alignment: HorizontalAlignment.leading, spacing: 15) {
                Text("Vibration Pattern")
                    .font(Font.headline)

                Picker("Pattern", selection: $selectedPattern) {
                    Text("Slow Pulse").tag(VibrationPattern.slowPulse)
                    Text("Rhythmic").tag(VibrationPattern.rhythmic)
                    Text("Heartbeat").tag(VibrationPattern.heartbeat)
                }
                .pickerStyle(SegmentedPickerStyle())
            }
            .padding()

            // Duration
            VStack(alignment: HorizontalAlignment.leading, spacing: 10) {
                Text("Duration: \(Int(duration)) minutes")
                    .font(Font.headline)

                Slider(value: $duration, in: 1...5, step: 1)
                    .tint(Color.purple)
            }
            .padding()

            // Start/Stop Button
            Button(action: {
                if isActive {
                    stopVibration()
                } else {
                    startVibration()
                }
            }) {
                HStack {
                    Image(systemName: isActive ? "stop.fill" : "play.fill")
                    Text(isActive ? "Stop" : "Start")
                }
                .font(Font.headline)
                .foregroundColor(Color.white)
                .frame(maxWidth: CGFloat.infinity)
                .padding()
                .background(isActive ? Color.red : Color.purple)
                .cornerRadius(15)
            }
            .padding(Edge.Set.horizontal)
        }
        .padding()
        .navigationTitle("Vibration Therapy")
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
        #endif
        .onDisappear {
            stopVibration()
        }
    }

    private func startVibration() {
        isActive = true
        VibrationService.shared.startVibrationPattern(selectedPattern)

        // Stop after duration
        DispatchQueue.main.asyncAfter(deadline: .now() + duration * 60) {
            stopVibration()
        }
    }

    private func stopVibration() {
        isActive = false
        VibrationService.shared.stopVibration()
    }
}
