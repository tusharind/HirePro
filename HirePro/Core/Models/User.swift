import Foundation

struct User: Decodable {
    let id: String
    let name: String
    let email: String
    let role: UserRole
    let token: String
}



