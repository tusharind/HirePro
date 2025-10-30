import SwiftUI

enum UserRole: String, Codable {
    case talentAcquisition = "TA_TEAM"
    case manager = "MANAGER"
    case admin = "ADMIN"
    case interviewer = "INTERVIEWER"
}
