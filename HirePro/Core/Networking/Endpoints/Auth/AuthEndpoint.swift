import Foundation

enum AuthEndpoint: Endpoint {
    case login(email: String, password: String)
    case signUp(name: String, email: String, password: String)

    var path: String {
        switch self {
        case .login:
            return "/api/auth/login"
        case .signUp:
            return "/api/auth/signup"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .login, .signUp:
            return .post
        }
    }

    var body: Encodable? {
        switch self {
        case let .login(email, password):
            return LoginRequest(email: email, password: password)

        case let .signUp(name, email, password):
            return SignUpRequest(name: name, email: email, password: password)
        }
    }

    var headers: [String: String]? {
        ["Content-Type": "application/json"]
    }
}

