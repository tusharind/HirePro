import Foundation

struct Interview: Identifiable {
    let id = UUID()
    let candidateName: String
    let stage: String
    let time: String
}
