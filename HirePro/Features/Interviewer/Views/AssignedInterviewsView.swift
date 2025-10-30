import SwiftUI

struct AssignedInterviewsView: View {
    let interviews: [Interview] = [
        .init(candidateName: "Tushar Jaiswal", stage: "L1", time: "10:00 AM"),
        .init(candidateName: "Anukriti Jain", stage: "L2", time: "11:30 AM"),
        .init(candidateName: "Amit Sharma", stage: "FitCheck", time: "2:00 PM"),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("Assigned Interviews")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top, 8)

                Divider()
                    .padding(.horizontal)

                ForEach(interviews) { interview in
                    InterviewCard(interview: interview)
                        .padding(.horizontal)
                }
            }
            .padding(.bottom)
        }
    }
}

#Preview {
    AssignedInterviewsView()
}
