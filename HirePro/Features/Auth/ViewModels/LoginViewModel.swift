import SwiftUI

// MARK: - ViewModel
@MainActor
final class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    func login(session: SessionManager) async {
        
        errorMessage = nil

        guard !email.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Email is required"
            return
        }

        guard isValidEmail(email) else {
            errorMessage = "Enter a valid email address"
            return
        }

        guard !password.isEmpty else {
            errorMessage = "Password is required"
            return
        }
        
        isLoading = true
        defer { isLoading = false }

        do {
            let response: LoginResponse = try await APIService.shared.request(
                AuthEndpoint.login(email: email, password: password),
                responseType: LoginResponse.self
            )

            if response.success {
                session.login(with: response.role, token: response.token)
            } else {
                errorMessage = response.message
            }
        } catch {
            errorMessage = "Login failed: \(error.localizedDescription)"
        }
    }

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegEx =
        #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return NSPredicate(format: "SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
}

