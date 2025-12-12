import SwiftUI

struct GroundingView: View {
    @State private var currentStep = 0
    @State private var items: [String] = Array(repeating: "", count: 15)
    
    private let steps = [
        ("5 Things You See", 5),
        ("4 Things You Touch", 4),
        ("3 Things You Hear", 3),
        ("2 Things You Smell", 2),
        ("1 Thing You Taste", 1)
    ]
    
    var body: some View {
        VStack(spacing: 30) {
            Text("5-4-3-2-1 Grounding")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)
            
            Text("Focus on your senses to ground yourself in the present moment")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding()
            
            if currentStep < steps.count {
                let (title, count) = steps[currentStep]
                let startIndex = steps.prefix(currentStep).reduce(0) { $0 + $1.1 }
                
                VStack(spacing: 20) {
                    Text(title)
                        .font(Font.title2)
                        .fontWeight(Font.Weight.semibold)
                    
                    ForEach(0..<count, id: \.self) { index in
                        TextField("Item \(index + 1)", text: Binding(
                            get: { items[startIndex + index] },
                            set: { items[startIndex + index] = $0 }
                        ))
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(Edge.Set.horizontal)
                    }
                    
                    Button(action: {
                        if currentStep < steps.count - 1 {
                            withAnimation {
                                currentStep += 1
                            }
                        } else {
                            completeGrounding()
                        }
                    }) {
                        Text(currentStep < steps.count - 1 ? "Next" : "Complete")
                            .font(Font.headline)
                            .foregroundColor(Color.white)
                            .frame(maxWidth: CGFloat.infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(15)
                    }
                    .padding(Edge.Set.horizontal)
                    .disabled(!allItemsFilled(for: currentStep))
                }
            } else {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(Font.system(size: 60))
                        .foregroundColor(Color.green)
                    
                    Text("Grounding Complete!")
                        .font(Font.title2)
                        .fontWeight(Font.Weight.bold)
                }
            }
        }
        .padding()
        .navigationTitle("Grounding" as String)
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
    }
    
    private func allItemsFilled(for step: Int) -> Bool {
        let (_, count) = steps[step]
        let startIndex = steps.prefix(step).reduce(0) { $0 + $1.1 }
        return (startIndex..<(startIndex + count)).allSatisfy { !items[$0].isEmpty }
    }
    
    private func completeGrounding() {
        // Award points and save session
        // TODO: Implement
        withAnimation {
            currentStep += 1
        }
    }
}

