import Foundation

struct ScheduleInterviewRequest: Encodable {
    let candidateId: String
    let interviewerId: String
    let date: String   
}
