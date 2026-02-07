import SwiftUI

struct RegisterView: View {

    @Environment(\.dismiss) var dismiss
    @StateObject private var authService = AuthService()

    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 20) {

            Text("Register")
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

            Button("Create account") {
                authService.register(email: email, password: password) { error in
                    if error == nil {
                        dismiss()
                    } else {
                        errorMessage = error
                    }
                }
            }
            .buttonStyle(.borderedProminent)

        }
        .padding()
    }
}
