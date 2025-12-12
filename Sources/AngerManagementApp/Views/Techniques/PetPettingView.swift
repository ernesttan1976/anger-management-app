import SwiftUI

struct PetPettingView: View {
    @EnvironmentObject var appState: AppState
    @State private var isPetting = false
    @State private var pettingDuration: TimeInterval = 0

    var body: some View {
        VStack(spacing: 30) {
            Text("Pet Petting")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            Text("Stroke your pet to feel the calming purring vibration")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding()

            if let pet = appState.currentPet {
                PetView(pet: pet, isPetting: $isPetting, pettingDuration: $pettingDuration)
                    .frame(height: 300)

                if isPetting {
                    Text("Petting... \(Int(pettingDuration))s")
                        .font(Font.headline)
                        .foregroundColor(Color.primary)
                } else {
                    Text("Drag your finger across your pet")
                        .font(Font.subheadline)
                        .foregroundColor(Color.secondary)
                }
            } else {
                Text("No pet selected")
                    .foregroundColor(Color.secondary)
            }
        }
        .padding()
        .navigationTitle("Pet Petting")
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
        #endif
    }
}
