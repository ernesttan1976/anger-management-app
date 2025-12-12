#if !SKIP
    import CoreHaptics
    import AudioToolbox
#endif

class VibrationService {
    static let shared = VibrationService()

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

    func startVibrationPattern(_ pattern: VibrationPattern) {
        #if !SKIP
            guard let engine = hapticEngine else {
                // Fallback to simple vibration
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                return
            }

            do {
                var events: [CHHapticEvent] = []
                var time: Float = 0

                switch pattern {
                case .slowPulse:
                    for _ in 0..<10 {
                        let intensity = CHHapticEventParameter(
                            parameterID: .hapticIntensity, value: 0.5)
                        let sharpness = CHHapticEventParameter(
                            parameterID: .hapticSharpness, value: 0.3)
                        let event = CHHapticEvent(
                            eventType: .hapticContinuous,
                            parameters: [intensity, sharpness],
                            relativeTime: TimeInterval(time),
                            duration: 0.5
                        )
                        events.append(event)
                        time += 1.0
                    }

                case .rhythmic:
                    for _ in 0..<20 {
                        let intensity = CHHapticEventParameter(
                            parameterID: .hapticIntensity, value: 0.4)
                        let sharpness = CHHapticEventParameter(
                            parameterID: .hapticSharpness, value: 0.2)
                        let event = CHHapticEvent(
                            eventType: .hapticTransient,
                            parameters: [intensity, sharpness],
                            relativeTime: TimeInterval(time)
                        )
                        events.append(event)
                        time += 0.3
                    }

                case .heartbeat:
                    for _ in 0..<10 {
                        // Double beat
                        for beat in 0..<2 {
                            let intensity = CHHapticEventParameter(
                                parameterID: .hapticIntensity, value: 0.6)
                            let sharpness = CHHapticEventParameter(
                                parameterID: .hapticSharpness, value: 0.4)
                            let event = CHHapticEvent(
                                eventType: .hapticTransient,
                                parameters: [intensity, sharpness],
                                relativeTime: TimeInterval(time + Float(beat) * 0.1)
                            )
                            events.append(event)
                        }
                        time += 1.0
                    }
                }

                let hapticPattern = try CHHapticPattern(events: events, parameters: [])
                let player = try engine.makePlayer(with: hapticPattern)
                try player.start(atTime: 0)
            } catch {
                print("Error playing vibration pattern: \(error)")
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            }
        #endif
    }

    func stopVibration() {
        #if !SKIP
            // Stop any ongoing vibration
            hapticEngine?.stop()
            createEngine()
        #endif
    }
}

enum VibrationPattern {
    case slowPulse
    case rhythmic
    case heartbeat
}
