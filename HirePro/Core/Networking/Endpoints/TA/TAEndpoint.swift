import SwiftUI

enum TAEndpoint: Endpoint {
    case getAllCandidates
    case createCandidate(candidate: TACandidateRequest)
    case updateCandidateStatus(id: String, status: String)

    var path: String {
        switch self {
        case .getAllCandidates:
            return "/api/ta-team/candidates"
        case .createCandidate:
            return "/api/ta-team/save/candidate"
        case .updateCandidateStatus(let id, _):
            return "/candidates/\(id)/status"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .getAllCandidates: return .get
        case .createCandidate: return .post
        case .updateCandidateStatus: return .put
        }
    }

    var body: Encodable? {
        switch self {
        case .createCandidate(let candidate): return candidate
        case .updateCandidateStatus(_, let status): return ["status": status]
        default: return nil
        }
    }

    var headers: [String : String]? {
        ["Content-Type": "application/json"]
    }
}
