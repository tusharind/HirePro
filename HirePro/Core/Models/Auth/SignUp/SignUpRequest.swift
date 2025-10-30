import SwiftUI

struct SignUpRequest: Encodable {
    let name: String
    let email: String
    let password: String
}
