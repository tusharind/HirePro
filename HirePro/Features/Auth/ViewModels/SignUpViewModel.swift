import SwiftUI

@MainActor
final class SignUpViewModel: ObservableObject {
    @Published var fullName = ""
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    func signUp(session: SessionManager) async {
        // Input validation
        guard !fullName.isEmpty, !email.isEmpty, !password.isEmpty else {
            errorMessage = "All fields are required"
            return
        }

        guard password == confirmPassword else {
            errorMessage = "Passwords do not match"
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let response: SignUpResponse = try await APIService.shared.request(
                AuthEndpoint.signUp(name: fullName, email: email, password: password),
                responseType: SignUpResponse.self
            )

            if response.success {
                session.login(with: response.role, token: response.token)
            } else {
                errorMessage = response.message
            }
        } catch {
            errorMessage = "Sign up failed: \(error.localizedDescription)"
        }
    }
}
