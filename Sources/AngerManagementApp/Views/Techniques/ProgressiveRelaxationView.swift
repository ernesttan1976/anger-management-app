import SwiftUI

struct ProgressiveRelaxationView: View {
    @State private var currentStep = 0
    @State private var isTensed = false

    private let muscleGroups = [
        "Feet and calves",
        "Thighs and glutes",
        "Hands and forearms",
        "Upper arms and shoulders",
        "Stomach and core",
        "Chest and back",
        "Face and neck",
    ]

    var body: some View {
        VStack(spacing: 30) {
            Text("Progressive Muscle Relaxation")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            if currentStep < muscleGroups.count {
                VStack(spacing: 20) {
                    Text("Step \(currentStep + 1) of \(muscleGroups.count)")
                        .font(Font.headline)
                        .foregroundColor(Color.secondary)

                    Text(muscleGroups[currentStep])
                        .font(Font.title2)
                        .fontWeight(Font.Weight.semibold)

                    Text(isTensed ? "Tense and hold..." : "Relax and breathe")
                        .font(Font.title3)
                        .foregroundColor(isTensed ? Color.red : Color.green)

                    Button(action: {
                        if !isTensed {
                            // Tense
                            withAnimation {
                                isTensed = true
                            }

                            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                                // Release
                                withAnimation {
                                    isTensed = false
                                }

                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                    // Next step
                                    if currentStep < muscleGroups.count - 1 {
                                        withAnimation {
                                            currentStep += 1
                                        }
                                    } else {
                                        completeRelaxation()
                                    }
                                }
                            }
                        }
                    }) {
                        Text(isTensed ? "Holding..." : "Tense")
                            .font(Font.headline)
                            .foregroundColor(Color.white)
                            .frame(maxWidth: CGFloat.infinity)
                            .padding()
                            .background(isTensed ? Color.orange : Color.blue)
                            .cornerRadius(15)
                    }
                    .padding(Edge.Set.horizontal)
                    .disabled(isTensed)
                }
            } else {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(Font.system(size: 60))
                        .foregroundColor(Color.green)

                    Text("Relaxation Complete!")
                        .font(Font.title2)
                        .fontWeight(Font.Weight.bold)
                }
            }
        }
        .padding()
        .navigationTitle("Muscle Relaxation")
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
        #endif
    }

    private func completeRelaxation() {
        // Award points and save session
        // TODO: Implement
    }
}
