import SwiftUI

struct SignUpResponse: Codable {
    let success: Bool
    let message: String
    let token: String
    let role: UserRole
}
