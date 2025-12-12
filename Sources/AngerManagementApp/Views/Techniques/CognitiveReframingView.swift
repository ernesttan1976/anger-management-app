import SwiftUI

struct CognitiveReframingView: View {
    @EnvironmentObject var appState: AppState
    @State private var situation: String = ""
    @State private var reframing: String = ""
    @State private var isLoading = false
    @State private var showReframing = false

    var body: some View {
        VStack(spacing: 30) {
            Text("Cognitive Reframing")
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            Text("Describe a situation and get AI-powered perspective")
                .font(Font.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding()

            VStack(alignment: HorizontalAlignment.leading, spacing: 10) {
                Text("What's the situation?")
                    .font(Font.headline)

                TextField("Describe what happened...", text: $situation, axis: Axis.vertical)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .lineLimit(5...10)
            }
            .padding()

            if isLoading {
                ProgressView("Getting reframing suggestion...")
            }

            if showReframing && !reframing.isEmpty {
                VStack(alignment: HorizontalAlignment.leading, spacing: 10) {
                    Text("Alternative Perspective:")
                        .font(Font.headline)

                    Text(reframing)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(10)
                }
                .padding()
            }

            Button(action: {
                getReframing()
            }) {
                Text("Get Reframing")
                    .font(Font.headline)
                    .foregroundColor(Color.white)
                    .frame(maxWidth: CGFloat.infinity)
                    .padding()
                    .background(Color.indigo)
                    .cornerRadius(15)
            }
            .padding(Edge.Set.horizontal)
            .disabled(situation.isEmpty || isLoading)
        }
        .padding()
        .navigationTitle("Reframing" as String)
        #if os(iOS)
            .navigationBarTitleDisplayMode(NavigationBarItem.TitleDisplayMode.inline)
            #endif
    }

    private func getReframing() {
        isLoading = true
        showReframing = false

        AIService.shared.getReframingSuggestion(for: situation) { result in
            DispatchQueue.main.async {
                isLoading = false

                switch result {
                case .success(let suggestion):
                    reframing = suggestion
                    showReframing = true

                    // Award points
                    if let user = appState.currentUser {
                        GamificationService.shared.addPoints(
                            30,
                            source: .technique,
                            for: user
                        )
                    }

                case .failure(let error):
                    reframing = "Error: \(error.localizedDescription)"
                    showReframing = true
                }
            }
        }
    }
}
