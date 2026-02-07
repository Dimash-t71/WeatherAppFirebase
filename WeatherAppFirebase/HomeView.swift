import SwiftUI
import FirebaseAuth

struct HomeView: View {

    @EnvironmentObject var authService: AuthService

    var body: some View {
        VStack(spacing: 24) {
            Text("Welcome 👋")
                .font(.largeTitle)
                .bold()

            Text(authService.user?.email ?? "")
                .foregroundColor(.gray)

            Button("Logout") {
                authService.logout()
            }
            .foregroundColor(.red)
        }
        .padding()
    }
}
