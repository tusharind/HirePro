import SwiftUI

struct ScheduleGDRequest: Encodable {
    let interviewerId: Int
    let candidateIds: [Int]
    let timeSlot: TimeSlot
}

enum TimeSlot: String, Codable, CaseIterable {
    case morning = "MORNING"
    case afternoon = "AFTERNOON"
    case evening = "EVENING"
}
