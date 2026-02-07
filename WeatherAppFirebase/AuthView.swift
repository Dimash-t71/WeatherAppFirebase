import SwiftUI

struct AuthView: View {

    @EnvironmentObject var auth: AuthService

    @State private var email = ""
    @State private var password = ""
    @State private var error: String?

    var body: some View {
        VStack(spacing: 20) {

            Text("Login / Register")
                .font(.largeTitle)
                .bold()

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            if let error {
                Text(error)
                    .foregroundColor(.red)
            }

            Button("Login") {
                auth.login(email: email, password: password) { err in
                    error = err
                }
            }

            Button("Register") {
                auth.register(email: email, password: password) { err in
                    error = err
                }
            }
        }
        .padding()
    }
}
