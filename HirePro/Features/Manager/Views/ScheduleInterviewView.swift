import SwiftUI

struct ScheduleInterviewView: View {
    let candidate: Candidate

    @State private var selectedInterviewer: Interviewer?
    @State private var selectedDate = Date()

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                CandidateCard(candidate: candidate)

                InterviewerSelection(
                    interviewers: interviewers,
                    selectedInterviewer: $selectedInterviewer
                )

                DatePickerCard(selectedDate: $selectedDate)

                ConfirmButton(
                    selectedInterviewer: $selectedInterviewer,
                    selectedDate: selectedDate
                )

                Spacer(minLength: 40)
            }
            .padding(.vertical)
        }
        .navigationTitle("Schedule Interview")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Confirm Button
struct ConfirmButton: View {
    @Binding var selectedInterviewer: Interviewer?
    let selectedDate: Date

    var body: some View {
        Button {
            print(
                "Scheduled with \(selectedInterviewer?.name ?? "N/A") on \(selectedDate)"
            )
        } label: {
            Label("Confirm Schedule", systemImage: "calendar.badge.checkmark")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    ZStack {
                        if selectedInterviewer == nil {
                            LinearGradient(
                                colors: [
                                    .orange.opacity(0.4), .pink.opacity(0.4),
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        } else {
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        }
                    }
                    .cornerRadius(16)
                )
                .foregroundColor(.white)
                .padding(.horizontal)
                .shadow(
                    color: selectedInterviewer != nil
                        ? .blue.opacity(0.4) : .clear,
                    radius: 5,
                    x: 0,
                    y: 3
                )
        }
        .disabled(selectedInterviewer == nil)
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        ScheduleInterviewView(
            candidate: Candidate(
                name: "Tushar Jaiswal",
                stage: "L1",
                status: "Pending",
                email: "tushar@example.com"
            )
        )
    }
}


