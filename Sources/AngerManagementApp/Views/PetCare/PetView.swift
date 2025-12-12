import SwiftUI

struct PetView: View {
    let pet: Pet
    @Binding var isPetting: Bool
    @Binding var pettingDuration: TimeInterval
    @State private var petScale: CGFloat = 1.0
    @State private var showHearts = false
    @State private var purringTimer: Timer?
    
    var body: some View {
        VStack {
            // Pet Image/Animation
            ZStack {
                // Pet representation
                Image(systemName: petIcon)
                    .font(Font.system(size: 120))
                    .foregroundColor(petColor)
                    .scaleEffect(petScale)
                    .animation(Animation.spring(response: 0.3, dampingFraction: 0.6), value: petScale)
                
                // Hearts animation
                if showHearts {
                    ForEach(0..<5, id: \.self) { index in
                        Image(systemName: "heart.fill")
                            .foregroundColor(Color.pink)
                            .font(Font.system(size: 20))
                            .offset(
                                x: CGFloat.random(in: -50...50),
                                y: CGFloat.random(in: -80...(-40))
                            )
                            .opacity(0)
                            .animation(
                                Animation.easeOut(duration: 1.0)
                                .delay(Double(index) * 0.1),
                                value: showHearts
                            )
                    }
                }
            }
            .frame(height: 200)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in
                        if !isPetting {
                            startPetting()
                        }
                    }
                    .onEnded { _ in
                        stopPetting()
                    }
            )
            
            // Pet Info
            Text(pet.name ?? "Your Pet")
                .font(Font.title2)
                .fontWeight(Font.Weight.semibold)
            
            Text(petTypeDisplayName)
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
        }
        .onDisappear {
            stopPetting()
        }
    }
    
    private var petIcon: String {
        switch pet.petType {
        case "cat": return "🐱"
        case "dog": return "🐶"
        case "hamster": return "🐹"
        case "parrot": return "🦜"
        default: return "🐾"
        }
    }
    
    private var petColor: Color {
        switch pet.petType {
        case "cat": return .orange
        case "dog": return .brown
        case "hamster": return .yellow
        case "parrot": return .green
        default: return .gray
        }
    }
    
    private var petTypeDisplayName: String {
        switch pet.petType {
        case "cat": return "Cat"
        case "dog": return "Dog"
        case "hamster": return "Hamster"
        case "parrot": return "Parrot"
        default: return "Pet"
        }
    }
    
    private func startPetting() {
        isPetting = true
        petScale = 1.1
        showHearts = true
        
        // Start purring vibration for cats
        if pet.petType == "cat" {
            HapticService.shared.playPurring()
        } else {
            HapticService.shared.playImpact(style: .light)
        }
        
        // Start timer for petting duration
        let startTime = Date()
        purringTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            pettingDuration = Date().timeIntervalSince(startTime)
            
            // Award points for 30+ seconds
            if pettingDuration >= 30 && Int(pettingDuration) % 30 == 0 {
                // Award points (handled by view model)
            }
        }
    }
    
    private func stopPetting() {
        isPetting = false
        petScale = 1.0
        showHearts = false
        purringTimer?.invalidate()
        purringTimer = nil
    }
}

