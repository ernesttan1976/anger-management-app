import SwiftUI
import Foundation

extension Color {
    static let calmBlue: Color = Color(red: 0.4, green: 0.7, blue: 0.9)
    static let calmGreen: Color = Color(red: 0.5, green: 0.8, blue: 0.6)
    static let calmPurple: Color = Color(red: 0.7, green: 0.5, blue: 0.9)
}

extension View {
    func cardStyle() -> some View {
        self
            .padding()
            .background(Color.white.opacity(0.8))
            .cornerRadius(15)
            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

