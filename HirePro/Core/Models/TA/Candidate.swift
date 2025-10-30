import SwiftUI

struct Candidate: Hashable,Decodable {
    let name: String
    let stage: String
    let status: String
    let email: String
}
struct CandidateList: Hashable,Identifiable {
    let id: UUID
    let name: String
    let stage: String
    let status: String
    let email: String
}

struct CandidateListResponse: Hashable, Decodable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let college: String
    let session: String? 
}


struct TACandidateResponse: Codable, Identifiable {
    var id: Int?
    let name: String
    let email: String
    let college: String
    let session: String?
}

struct CandidateItem: Identifiable, Hashable {
    let id: Int
    let name: String
    let email: String
    let college: String
    var stage: String = "L1"
    var status: String = "Pending"

    init(from response: CandidateListResponse) {
        self.id = response.id
        self.name = response.name
        self.email = response.email
        self.college = response.college
        self.stage = "L1"
        self.status = "Pending"   
    }
}
