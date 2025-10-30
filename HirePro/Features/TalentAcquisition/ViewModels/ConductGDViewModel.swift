import SwiftUI

@MainActor
final class ConductGDViewModel: ObservableObject {
    @Published var selectedInterviewerId: Int?
    @Published var selectedCandidateIds: [Int] = []
    @Published var selectedSlot: TimeSlot = .morning
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var gdSession: GDSessionResponse?

    func conductGD() async {
        guard let interviewerId = selectedInterviewerId, !selectedCandidateIds.isEmpty else {
            errorMessage = "Please select interviewer and candidates"
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let response: GDSessionResponse = try await APIService.shared.request(
                GDSessionEndpoint.scheduleGD(
                    interviewerId: interviewerId,
                    candidateIds: selectedCandidateIds,
                    timeSlot: selectedSlot
                ),
                responseType: GDSessionResponse.self
            )

            gdSession = response
        } catch {
            errorMessage = "Failed to schedule GD: \(error.localizedDescription)"
        }
    }
}
