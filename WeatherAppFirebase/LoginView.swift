import SwiftUI

struct LoginView: View {

    @StateObject private var authService = AuthService()

    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage: String?
    @State private var showRegister = false

    var body: some View {
        VStack(spacing: 20) {

            Text("Login")
                .font(.largeTitle)
                .bold()

            TextField("Email", text: $email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(8)

            SecureField("Password", text: $password)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(8)

            if let errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }

            Button("Login") {
                authService.login(email: email, password: password) { error in
                    errorMessage = error
                }
            }
            .buttonStyle(.borderedProminent)

            Button("Create account") {
                showRegister = true
            }
            .padding(.top, 8)

        }
        .padding()
        .sheet(isPresented: $showRegister) {
            RegisterView()
        }
    }
}
