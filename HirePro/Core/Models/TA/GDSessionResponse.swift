import SwiftUI

struct GDSessionResponse: Codable {
    let sessionId: Int
    let status: GDStatus
    let slot: String
    let scheduledAt: String
    let interviewer: GDInterviewer
    let candidates: [GDCandidate]
}

enum GDStatus: String, Codable {
    case pending = "PENDING"
    case ongoing = "ONGOING"
    case completed = "COMPLETED"
    case cancelled = "CANCELLED"
}

struct GDInterviewer: Codable {
    let id: Int
    let name: String
    let email: String
}

struct GDCandidate: Codable {
    let id: Int
    let name: String
    let college: String
    let email: String
}
