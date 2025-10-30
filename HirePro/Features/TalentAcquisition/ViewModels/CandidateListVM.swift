import SwiftUI

@MainActor
final class CandidateListViewModel: ObservableObject {
    @Published var candidates: [CandidateItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    var token: String?

    func fetchCandidates() async {
        guard let token = token else {
            errorMessage = "User not authenticated"
            return
        }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let endpoint = TAEndpoint.getAllCandidates

            let response: [CandidateListResponse] = try await APIService.shared
                .request(
                    endpoint,
                    responseType: [CandidateListResponse].self
                )

            candidates = response.map { CandidateItem(from: $0) }

        } catch {
            errorMessage = "Failed to fetch candidates: \(error.localizedDescription)"
        }
    }
}

