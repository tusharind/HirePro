import SwiftUI

struct Evaluation: Codable {
    let candidateId: String
    let round: String
    let marks: Int
    let status: String
    let feedback: String
}
