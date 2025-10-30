import SwiftUI

struct ConductGDView: View {
    @StateObject private var viewModel = ConductGDViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Conduct GD")
                .font(.title)
                .bold()

            Picker("Time Slot", selection: $viewModel.selectedSlot) {
                ForEach(TimeSlot.allCases, id: \.self) { slot in
                    Text(slot.rawValue.capitalized)
                }
            }
            .pickerStyle(.segmented)

            TextField("Interviewer ID", value: $viewModel.selectedInterviewerId, format: .number)
                .textFieldStyle(.roundedBorder)

            TextField("Candidate IDs (comma-separated)", text: .constant(""))
                .textFieldStyle(.roundedBorder)

            if viewModel.isLoading {
                ProgressView()
            } else {
                Button("Schedule GD") {
                    Task { await viewModel.conductGD() }
                }
                .buttonStyle(.borderedProminent)
            }

            if let session = viewModel.gdSession {
                VStack(alignment: .leading, spacing: 10) {
                    Text("GD Session ID: \(session.sessionId)")
                    Text("Status: \(session.status.rawValue)")
                    Text("Slot: \(session.slot)")
                    Text("Scheduled At: \(session.scheduledAt)")
                }
                .padding()
            }

            if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red)
            }
        }
        .padding()
    }
}
