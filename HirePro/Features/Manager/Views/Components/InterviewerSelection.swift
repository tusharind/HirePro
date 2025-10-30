import SwiftUI

struct InterviewerSelection: View {
    let interviewers: [Interviewer]
    @Binding var selectedInterviewer: Interviewer?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Select Interviewer")
                .font(.headline)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(interviewers) { interviewer in
                        InterviewerCard(
                            interviewer: interviewer,
                            isSelected: selectedInterviewer?.id == interviewer.id
                        )
                        .onTapGesture {
                            selectedInterviewer = interviewer
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}
