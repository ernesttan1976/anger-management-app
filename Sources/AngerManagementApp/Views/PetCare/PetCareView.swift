import SwiftUI

struct PetCareView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = PetCareViewModel()
    @State private var showingFeeding = false
    @State private var isPetting = false
    @State private var pettingDuration: TimeInterval = 0

    var body: some View {
        NavigationView {
            ZStack {
                // Background
                LinearGradient(
                    colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                    startPoint: UnitPoint.topLeading,
                    endPoint: UnitPoint.bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        // Pet Display
                        if let pet = appState.currentPet {
                            PetView(
                                pet: pet, isPetting: $isPetting, pettingDuration: $pettingDuration
                            )
                            .padding()

                            // Happiness Meter
                            PetHappinessMeterView(pet: pet)
                                .padding(Edge.Set.horizontal)

                            // Feeding Button
                            Button(action: {
                                showingFeeding = true
                            }) {
                                HStack {
                                    Image(systemName: "heart.fill")
                                    Text("Feed Your Pet")
                                }
                                .font(Font.headline)
                                .foregroundColor(Color.white)
                                .frame(maxWidth: CGFloat.infinity)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [Color.pink, Color.purple],
                                        startPoint: UnitPoint.leading,
                                        endPoint: UnitPoint.trailing
                                    )
                                )
                                .cornerRadius(15)
                            }
                            .padding(Edge.Set.horizontal)
                            .padding(Edge.Set.top)

                            // Petting Instructions
                            if !isPetting {
                                Text("Drag your finger across your pet to stroke them")
                                    .font(Font.caption)
                                    .foregroundColor(Color.secondary)
                                    .padding(Edge.Set.top, 5)
                            } else {
                                Text("Petting... \(Int(pettingDuration))s")
                                    .font(Font.caption)
                                    .foregroundColor(Color.primary)
                                    .padding(Edge.Set.top, 5)
                            }
                        } else {
                            // No pet selected
                            VStack(spacing: 20) {
                                Image(systemName: "pawprint.fill")
                                    .font(Font.system(size: 60))
                                    .foregroundColor(Color.gray)

                                Text("No Pet Selected")
                                    .font(Font.title2)
                                    .fontWeight(Font.Weight.semibold)

                                Button("Choose Your Pet") {
                                    // Show pet selection
                                }
                                .buttonStyle(BorderedProminentButtonStyle())
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("Pet Care")
            .sheet(isPresented: $showingFeeding) {
                FeedingInterfaceView()
            }
            .onAppear {
                viewModel.loadPet(user: appState.currentUser)
            }
        }
    }
}
