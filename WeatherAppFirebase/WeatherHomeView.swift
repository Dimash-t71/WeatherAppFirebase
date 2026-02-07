import SwiftUI

struct WeatherHomeView: View {

    @EnvironmentObject var auth: AuthService

    var body: some View {
        VStack(spacing: 20) {

            Text("Weather App")
                .font(.largeTitle)
                .bold()

            Text("User is logged in ✅")

            Button("Logout") {
                auth.logout()
            }
            .foregroundColor(.red)
        }
        .padding()
    }
}
