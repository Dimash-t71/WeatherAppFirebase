import Foundation
import FirebaseAuth
import FirebaseFirestore
import Combine

final class AuthService: ObservableObject {

    @Published var user: User?

    private let db = Firestore.firestore()

    init() {
        self.user = Auth.auth().currentUser

        Auth.auth().addStateDidChangeListener { _, user in
            self.user = user
        }
    }

    // MARK: - Register
    func register(
        email: String,
        password: String,
        completion: @escaping (String?) -> Void
    ) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(error.localizedDescription)
                return
            }

            guard let user = result?.user else {
                completion("User creation failed")
                return
            }

            self.saveUserProfile(user: user)
            completion(nil)
        }
    }

    // MARK: - Login
    func login(
        email: String,
        password: String,
        completion: @escaping (String?) -> Void
    ) {
        Auth.auth().signIn(withEmail: email, password: password) { _, error in
            completion(error?.localizedDescription)
        }
    }

    // MARK: - Logout
    func logout() {
        try? Auth.auth().signOut()
    }

    // MARK: - Firestore
    private func saveUserProfile(user: User) {
        let profile = UserProfile(
            id: user.uid,
            email: user.email ?? "",
            createdAt: Date()
        )

        do {
            try db
                .collection("users")
                .document(profile.id)
                .setData(from: profile)
        } catch {
            print("❌ Firestore error:", error.localizedDescription)
        }
    }
}
