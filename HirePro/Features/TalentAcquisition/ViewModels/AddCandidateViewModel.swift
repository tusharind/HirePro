import SwiftUI

@MainActor
final class AddCandidateViewModel: ObservableObject {
    @Published var name = ""
    @Published var email = ""
    @Published var college = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var successMessage: String?

    func addCandidate(token: String) async {
        guard !name.isEmpty, !email.isEmpty, !college.isEmpty else {
            errorMessage = "All fields are required"
            return
        }

        isLoading = true
        defer { isLoading = false }

        let candidateRequest = TACandidateRequest(name: name, college: college, email: email)
        do {
            let response: TACandidateResponse = try await APIService.shared.request(
                TAEndpoint.createCandidate(candidate: candidateRequest),
                responseType: TACandidateResponse.self
            )

            successMessage = "Candidate \(response.name) added successfully!"
            name = ""
            email = ""
            college = ""
        } catch {
            errorMessage = "Failed to add candidate: \(error.localizedDescription)"
        }
    }
}
