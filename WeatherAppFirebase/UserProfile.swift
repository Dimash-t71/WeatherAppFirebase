import Foundation

struct UserProfile: Identifiable, Codable {
    let id: String
    let email: String
    let createdAt: Date
}
