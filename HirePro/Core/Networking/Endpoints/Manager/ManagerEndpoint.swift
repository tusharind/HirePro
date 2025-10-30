import SwiftUI

enum ManagerEndpoint: Endpoint {
    case scheduleInterview(request: ScheduleInterviewRequest)
    case getInterviews
    case getAllCandidates
    case scheduleGD(request: ScheduleGDRequest)

    var path: String {
        switch self {
        case .scheduleInterview:
            return "/interviews"
        case .getInterviews:
            return "/interviews"
        case .getAllCandidates:
            return "/candidates"
        case .scheduleGD:
            return "/api/gd/schedule"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .scheduleInterview, .scheduleGD:
            return .post
        case .getInterviews, .getAllCandidates:
            return .get
        }
    }

    var body: Encodable? {
        switch self {
        case .scheduleInterview(let request):
            return request
        case .scheduleGD(let request):
            return request
        default:
            return nil
        }
    }

    var headers: [String: String]? {
        ["Content-Type": "application/json"]
    }
}

