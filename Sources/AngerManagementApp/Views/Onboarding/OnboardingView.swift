import SwiftUI

struct OnboardingView: View {
    @Binding var isComplete: Bool
    @State private var currentPage = 0

    private let persistence = PersistenceController.shared

    var body: some View {
        TabView(selection: $currentPage) {
            OnboardingPage(
                title: "Welcome",
                description: "Manage your anger with the help of your virtual pet companion",
                icon: "pawprint.fill",
                color: .blue
            )
            .tag(0)

            OnboardingPage(
                title: "Track Your Mood",
                description: "Regular check-ins help you understand your emotional patterns",
                icon: "heart.fill",
                color: .pink
            )
            .tag(1)

            OnboardingPage(
                title: "Practice Techniques",
                description: "Learn and practice evidence-based emotional regulation techniques",
                icon: "brain.head.profile",
                color: .purple
            )
            .tag(2)

            OnboardingPage(
                title: "Get Started",
                description: "Choose your pet companion and begin your journey",
                icon: "star.fill",
                color: .orange
            )
            .tag(3)
        }
        #if os(iOS)
            .tabViewStyle(PageTabViewStyle())
            .indexViewStyle(
                PageIndexViewStyle(
                    backgroundDisplayMode: PageIndexViewStyle.BackgroundDisplayMode.always))
        #else
            .tabViewStyle(DefaultTabViewStyle())
        #endif
        .overlay(alignment: Alignment.bottom) {
            VStack {
                Spacer()
                if currentPage == 3 {
                    Button(action: {
                        createUser()
                    }) {
                        Text("Get Started")
                            .font(Font.headline)
                            .foregroundColor(Color.white)
                            .frame(maxWidth: CGFloat.infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(15)
                    }
                    .padding()
                }
            }
        }
    }

    private func createUser() {
        let user = User()
        persistence.saveUser(user)

        AppState.shared.currentUser = user
        AppState.shared.loadUserData()

        isComplete = true
    }
}

struct OnboardingPage: View {
    let title: String
    let description: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: icon)
                .font(Font.system(size: 80))
                .foregroundColor(color)

            Text(title)
                .font(Font.title)
                .fontWeight(Font.Weight.bold)

            Text(description)
                .font(Font.body)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(TextAlignment.center)
                .padding(Edge.Set.horizontal)
        }
        .padding(Edge.Set.all)
    }
}
