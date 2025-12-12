import SwiftUI

struct BreathingExerciseView: View {
    let technique: TechniqueInfo
    @State private var isActive = false
    @State private var phase: BreathingPhase = .inhale
    @State private var count = 4
    @State private var timer: Timer?
    
    var body: some View {
        VStack(spacing: 30) {
            Text(technique.name)
                .font(Font.title)
                .fontWeight(Font.Weight.bold)
            
            // Breathing Circle
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [phase.color.opacity(0.3), phase.color.opacity(0.1)],
                            startPoint: UnitPoint.topLeading,
                            endPoint: UnitPoint.bottomTrailing
                        )
                    )
                    .frame(width: 200, height: 200)
                    .scaleEffect(phase == .inhale ? 1.2 : 1.0)
                    .animation(
                        Animation.easeInOut(duration: Double(count)),
                        value: phase
                    )
                
                Text("\(count)")
                    .font(Font.system(size: 60, weight: Font.Weight.bold))
                    .foregroundColor(phase.color)
            }
            
            Text(phase.instruction)
                .font(Font.title2)
                .foregroundColor(phase.color)
            
            // Controls
            Button(action: {
                if isActive {
                    stopBreathing()
                } else {
                    startBreathing()
                }
            }) {
                Text(isActive ? "Stop" : "Start")
                    .font(Font.headline)
                    .foregroundColor(Color.white)
                    .frame(maxWidth: CGFloat.infinity)
                    .padding()
                    .background(isActive ? Color.red : Color.blue)
                    .cornerRadius(15)
            }
            .padding(Edge.Set.horizontal)
        }
        .padding()
        .navigationTitle(technique.name as String)
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
        .onDisappear {
            stopBreathing()
        }
    }
    
    private func startBreathing() {
        isActive = true
        phase = .inhale
        count = 4
        cycleBreathing()
    }
    
    private func stopBreathing() {
        isActive = false
        timer?.invalidate()
        timer = nil
        phase = .inhale
        count = 4
    }
    
    private func cycleBreathing() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            count -= 1
            
            if count <= 0 {
                switch phase {
                case .inhale:
                    phase = .hold
                    count = 4
                case .hold:
                    phase = .exhale
                    count = 4
                case .exhale:
                    phase = .pause
                    count = 4
                case .pause:
                    phase = .inhale
                    count = 4
                }
            }
        }
    }
}

enum BreathingPhase {
    case inhale
    case hold
    case exhale
    case pause
    
    var instruction: String {
        switch self {
        case .inhale: return "Breathe In"
        case .hold: return "Hold"
        case .exhale: return "Breathe Out"
        case .pause: return "Pause"
        }
    }
    
    var color: Color {
        switch self {
        case .inhale: return Color.blue
        case .hold: return Color.purple
        case .exhale: return Color.green
        case .pause: return Color.gray
        }
    }
}

