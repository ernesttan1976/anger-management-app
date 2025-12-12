import SwiftUI

struct MovementView: View {
    @State private var isActive = false

    var body: some View {
        VStack(spacing: 30) {
            Text("Gentle Movement")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            Text("Slow, rhythmic movement to help calm your body")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding()

            // Movement animation placeholder
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 150, height: 150)
                    .scaleEffect(isActive ? 1.2 : 1.0)
                    .animation(
                        Animation.easeInOut(duration: 2.0)
                            .repeatForever(autoreverses: true),
                        value: isActive
                    )

                Image(systemName: "figure.walk")
                    .font(Font.system(size: 60))
                    .foregroundColor(Color.blue)
            }

            Button(action: {
                isActive.toggle()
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
        .navigationTitle("Movement" as String)
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
        #endif
    }
}
