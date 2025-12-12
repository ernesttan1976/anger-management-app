import SwiftUI

struct PetHappinessMeterView: View {
    let pet: Pet
    @State private var animatedHappiness: Double = 0

    var body: some View {
        VStack(alignment: HorizontalAlignment.leading, spacing: 8) {
            HStack {
                Text("Happiness")
                    .font(Font.headline)
                Spacer()
                Text("\(Int(animatedHappiness))%")
                    .font(Font.headline)
                    .foregroundColor(Color.primary)
            }

            GeometryReader { geometry in
                ZStack(alignment: Alignment.leading) {
                    // Background
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.2))

                    // Fill
                    RoundedRectangle(cornerRadius: 10)
                        .fill(
                            LinearGradient(
                                colors: happinessColors,
                                startPoint: UnitPoint.leading,
                                endPoint: UnitPoint.trailing
                            )
                        )
                        .frame(width: geometry.size.width * (animatedHappiness / 100))
                        .animation(
                            Animation.spring(response: 0.5, dampingFraction: 0.8),
                            value: animatedHappiness)
                }
            }
            .frame(height: 20)

            // Bond Level
            HStack {
                Text("Bond Level")
                    .font(Font.subheadline)
                    .foregroundColor(Color.secondary)
                Spacer()
                Text("\(Int(pet.bondLevel))%")
                    .font(Font.subheadline)
                    .foregroundColor(Color.secondary)
            }
        }
        .padding()
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
        .onAppear {
            animatedHappiness = Double(pet.happinessLevel)
        }
        .onChange(of: pet.happinessLevel) { newValue in
            withAnimation {
                animatedHappiness = Double(newValue)
            }
        }
    }

    private var happinessColors: [Color] {
        let happiness = Int(animatedHappiness)
        if happiness < 30 {
            return [Color.red, Color.orange]
        } else if happiness < 70 {
            return [Color.orange, Color.yellow]
        } else {
            return [Color.yellow, Color.green]
        }
    }
}
