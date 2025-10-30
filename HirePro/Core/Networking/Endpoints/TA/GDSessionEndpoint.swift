import Foundation
import SwiftUI

enum GDSessionEndpoint: Endpoint {
    case scheduleGD(interviewerId: Int, candidateIds: [Int], timeSlot: TimeSlot)

    var path: String {
        switch self {
        case .scheduleGD:
            return "/api/gd/schedule"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .scheduleGD:
            return .post
        }
    }

    var body: Encodable? {
        switch self {
        case let .scheduleGD(interviewerId, candidateIds, timeSlot):
            return ScheduleGDRequest(interviewerId: interviewerId, candidateIds: candidateIds, timeSlot: timeSlot)
        }
    }

    var headers: [String: String]? {
        ["Content-Type": "application/json"]
    }
}
