import Foundation
import SwiftUI

#if !SKIP
    @main
#endif
struct AngerManagementApp: App {
    let persistenceController = PersistenceController.shared

    init() {
        // Initialize app services
        _ = HapticService.shared
        _ = AudioService.shared
        _ = GamificationService.shared
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(AppState.shared)
        }
    }
}

// App-wide state
class AppState: ObservableObject {
    static let shared = AppState()

    @Published var currentUser: User?
    @Published var currentPet: Pet?
    @Published var totalXP: Int = 0
    @Published var level: Int = 1
    @Published var currentStreak: Int = 0

    private let persistence = PersistenceController.shared

    private init() {
        loadUserData()
    }

    func loadUserData() {
        // Load user data from persistence
        if let user = persistence.getCurrentUser() {
            self.currentUser = user
            self.totalXP = Int(user.totalXP)
            self.level = Int(user.level)
            self.currentStreak = Int(user.currentStreak)
            loadCurrentPet(for: user)
        } else {
            // Create default user if none exists
            let newUser = User()
            persistence.saveUser(newUser)
            self.currentUser = newUser
            self.totalXP = 0
            self.level = 1
            self.currentStreak = 0
        }
    }

    func loadCurrentPet(for user: User) {
        if let pet = persistence.getActivePet(for: user.id) {
            self.currentPet = pet
        }
    }

    func saveUser() {
        if var user = currentUser {
            user.totalXP = Int64(totalXP)
            user.level = Int64(level)
            user.currentStreak = Int64(currentStreak)
            persistence.saveUser(user)
            currentUser = user
        }
    }
}

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab = 0
    @State private var showOnboarding = false

    var body: some View {
        let group = Group {
            if showOnboarding || appState.currentUser == nil {
                OnboardingView(isComplete: $showOnboarding)
            } else {
                TabView(selection: $selectedTab) {
                    DashboardView()
                        .tabItem {
                            Label("Home", systemImage: "house.fill")
                        }
                        .tag(0)

                    PetCareView()
                        .tabItem {
                            Label("Pet", systemImage: "pawprint.fill")
                        }
                        .tag(1)

                    MoodCheckInView()
                        .tabItem {
                            Label("Mood", systemImage: "heart.fill")
                        }
                        .tag(2)

                    TechniquesLibraryView()
                        .tabItem {
                            Label("Techniques", systemImage: "brain.head.profile")
                        }
                        .tag(3)

                    AchievementsView()
                        .tabItem {
                            Label("Achievements", systemImage: "trophy.fill")
                        }
                        .tag(4)
                }
            }
        }
        let withOnAppear = group.onAppear {
            if appState.currentUser == nil {
                showOnboarding = true
            }
        }
        return withOnAppear
    }
}
