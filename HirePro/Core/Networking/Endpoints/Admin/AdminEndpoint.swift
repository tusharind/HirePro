import Foundation

enum AdminEndpoint: Endpoint {
    case dashboard(token: String)

    var path: String {
        switch self {
        case .dashboard:
            return "/api/admin/dashboard"
        }
    }

    var method: HTTPMethod {
        .get
    }

    var body: Encodable? { nil }

    var headers: [String: String]? {
        switch self {
        case .dashboard(let token):
            return [
                "Content-Type": "application/json",
                "Authorization": "Bearer \(token)"
            ]
        }
    }
}

