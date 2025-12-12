import SwiftUI

#if canImport(UIKit) && !SKIP
    import UIKit
#endif

struct PointsPopup: View {
    let points: Int
    @State private var offset: CGFloat = 0
    @State private var opacity: Double = 1

    var body: some View {
        let textView = Text("+\(points)")
            .font(Font.title2)
            .fontWeight(Font.Weight.bold)
            .foregroundColor(Color.green)
            .offset(y: offset)
            .opacity(opacity)
        return textView.onAppear {
            withAnimation(Animation.easeOut(duration: 1.0)) {
                offset = -50
                opacity = 0
            }
        }
    }
}

struct ConfettiView: View {
    @State private var particles: [Particle] = []

    var body: some View {
        let zStack = ZStack {
            ForEach(particles) { particle in
                Circle()
                    .fill(particle.color)
                    .frame(width: particle.size, height: particle.size)
                    .position(particle.position)
            }
        }
        return zStack.onAppear {
            createParticles()
        }
    }

    private func createParticles() {
        let colors: [Color] = [
            Color.red, Color.blue, Color.green, Color.yellow, Color.purple, Color.orange,
        ]
        #if canImport(UIKit) && !SKIP
            let screenWidth = UIScreen.main.bounds.width
            let screenHeight = UIScreen.main.bounds.height
        #else
            let screenWidth: CGFloat = 400
            let screenHeight: CGFloat = 800
        #endif
        for i in 0..<50 {
            let particle = Particle(
                id: i,
                position: CGPoint(
                    x: CGFloat.random(in: 0...screenWidth),
                    y: CGFloat.random(in: 0...screenHeight)
                ),
                color: colors.randomElement() ?? Color.blue,
                size: CGFloat.random(in: 5...15)
            )
            particles.append(particle)
        }
    }
}

struct Particle: Identifiable {
    let id: Int
    var position: CGPoint
    let color: Color
    let size: CGFloat
}
