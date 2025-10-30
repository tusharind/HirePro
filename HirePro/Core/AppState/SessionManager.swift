import Security
import SwiftUI

final class SessionManager: ObservableObject {

    static let shared = SessionManager()
    init() {}

    @Published var isLoggedIn: Bool = false
    @Published var userRole: UserRole?
    @Published var token: String?

    // MARK: - Public Methods
    func login(with role: UserRole, token: String) {
        self.userRole = role
        self.token = token
        self.isLoggedIn = true
        saveTokenToKeychain(token)
        saveRoleToUserDefaults(role)
    }

    func restoreSession() {
        if let savedToken = readTokenFromKeychain(),
            let savedRoleString = UserDefaults.standard.string(
                forKey: "userRole"
            ),
            let savedRole = UserRole(rawValue: savedRoleString)
        {
            self.token = savedToken
            self.userRole = savedRole
            self.isLoggedIn = true
        }
    }

    func logout() {
        clearKeychainToken()
        UserDefaults.standard.removeObject(forKey: "userRole")
        self.isLoggedIn = false
        self.userRole = nil
        self.token = nil
    }

    // MARK: - Private Helpers

    private func saveTokenToKeychain(_ token: String) {
        guard let data = token.data(using: .utf8) else { return }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "authToken",
        ]
        SecItemDelete(query as CFDictionary)

        let attributes: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "authToken",
            kSecValueData as String: data,
        ]
        SecItemAdd(attributes as CFDictionary, nil)
    }

    private func readTokenFromKeychain() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "authToken",
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]

        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)

        if status == errSecSuccess,
            let data = dataTypeRef as? Data,
            let token = String(data: data, encoding: .utf8)
        {
            return token
        }
        return nil
    }

    private func clearKeychainToken() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "authToken",
        ]
        SecItemDelete(query as CFDictionary)
    }

    private func saveRoleToUserDefaults(_ role: UserRole) {
        UserDefaults.standard.set(role.rawValue, forKey: "userRole")
    }
}
