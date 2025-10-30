import SwiftUI

struct InterviewCard: View {
    let interview: Interview
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(interview.candidateName)
                .font(.headline)
            Text("Stage: \(interview.stage)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text("Time: \(interview.time)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            HStack {
                Button("View Profile") {}
                    .buttonStyle(.borderedProminent)
                Button("Submit Feedback") {}
                    .buttonStyle(.bordered)
            }
            .padding(.top, 4)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }
}
