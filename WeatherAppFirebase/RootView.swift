import SwiftUI

struct RootView: View {

    @StateObject private var authService = AuthService()

    var body: some View {
        if authService.user != nil {
            HomeView()
                .environmentObject(authService)
        } else {
            ContentView()
                .environmentObject(authService)
        }
    }
}
