import SwiftUI

struct BodyScanView: View {
    @State private var currentPart = 0
    
    private let bodyParts = [
        "Head",
        "Neck",
        "Shoulders",
        "Chest",
        "Arms",
        "Hands",
        "Stomach",
        "Back",
        "Hips",
        "Legs",
        "Feet"
    ]
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Body Scan")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)
            
            Text("Focus your attention on each part of your body")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding()
            
            if currentPart < bodyParts.count {
                VStack(spacing: 20) {
                    Text("\(currentPart + 1) of \(bodyParts.count)")
                        .font(Font.headline)
                        .foregroundColor(Color.secondary)
                    
                    Text(bodyParts[currentPart])
                        .font(Font.title)
                        .fontWeight(Font.Weight.bold)
                    
                    Text("Notice any sensations in this area")
                        .font(Font.subheadline)
                        .foregroundColor(Color.secondary)
                    
                    Button(action: {
                        if currentPart < bodyParts.count - 1 {
                            withAnimation {
                                currentPart += 1
                            }
                        } else {
                            completeBodyScan()
                        }
                    }) {
                        Text(currentPart < bodyParts.count - 1 ? "Next" : "Complete")
                            .font(Font.headline)
                            .foregroundColor(Color.white)
                            .frame(maxWidth: CGFloat.infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(15)
                    }
                    .padding(Edge.Set.horizontal)
                }
            } else {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(Font.system(size: 60))
                        .foregroundColor(Color.green)
                    
                    Text("Body Scan Complete!")
                        .font(Font.title2)
                        .fontWeight(Font.Weight.bold)
                }
            }
        }
        .padding()
        .navigationTitle("Body Scan" as String)
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
    }
    
    private func completeBodyScan() {
        // Award points and save session
        // TODO: Implement
    }
}

