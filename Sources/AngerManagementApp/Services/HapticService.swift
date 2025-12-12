#if canImport(UIKit) && !SKIP
    import UIKit

    // Typealiases for UIKit types
    typealias ImpactFeedbackStyle = UIImpactFeedbackGenerator.FeedbackStyle
    typealias NotificationFeedbackType = UINotificationFeedbackGenerator.FeedbackType
#else
    // Placeholder types for non-UIKit platforms
    enum ImpactFeedbackStyle {
        case light
        case medium
        case heavy
    }

    enum NotificationFeedbackType {
        case success
        case warning
        case error
    }
#endif

#if !SKIP
    import CoreHaptics
#endif

class HapticService {
    static let shared = HapticService()

    #if !SKIP
        private var hapticEngine: CHHapticEngine?
    #endif

    private init() {
        #if !SKIP
            createEngine()
        #endif
    }

    #if !SKIP
        private func createEngine() {
            guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }

            do {
                hapticEngine = try CHHapticEngine()
                try hapticEngine?.start()
            } catch {
                print("Error creating haptic engine: \(error)")
            }
        }
    #endif

    func playImpact(style: ImpactFeedbackStyle = .medium) {
        #if canImport(UIKit) && !SKIP
            let generator = UIImpactFeedbackGenerator(style: style)
            generator.impactOccurred()
        #else
            // No-op for non-UIKit platforms
        #endif
    }

    func playNotification(type: NotificationFeedbackType) {
        #if canImport(UIKit) && !SKIP
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(type)
        #else
            // No-op for non-UIKit platforms
        #endif
    }

    func playSelection() {
        #if canImport(UIKit) && !SKIP
            let generator = UISelectionFeedbackGenerator()
            generator.selectionChanged()
        #else
            // No-op for non-UIKit platforms
        #endif
    }

    // Purring vibration pattern for cat petting
    func playPurring() {
        #if !SKIP
            guard let engine = hapticEngine else {
                // Fallback to simple vibration
                playImpact(style: .light)
                return
            }

            do {
                // Create rhythmic purring pattern
                var events: [CHHapticEvent] = []
                var time: Float = 0

                // Create multiple short, rhythmic pulses
                for _ in 0..<20 {
                    let intensity = CHHapticEventParameter(
                        parameterID: .hapticIntensity, value: 0.3)
                    let sharpness = CHHapticEventParameter(
                        parameterID: .hapticSharpness, value: 0.1)
                    let event = CHHapticEvent(
                        eventType: .hapticTransient,
                        parameters: [intensity, sharpness],
                        relativeTime: TimeInterval(time)
                    )
                    events.append(event)
                    time += 0.1  // 100ms intervals for purring rhythm
                }

                let pattern = try CHHapticPattern(events: events, parameters: [])
                let player = try engine.makePlayer(with: pattern)
                try player.start(atTime: 0)
            } catch {
                print("Error playing purring: \(error)")
                playImpact(style: .light)
            }
        #endif
    }

    func playCelebration() {
        #if !SKIP
            playNotification(type: .success)
            // Add additional haptic pattern for celebration
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                self.playImpact(style: .heavy)
            }
        #endif
    }
}
