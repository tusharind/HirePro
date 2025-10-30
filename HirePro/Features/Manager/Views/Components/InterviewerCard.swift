import SwiftUI

struct InterviewerCard: View {
    let interviewer: Interviewer
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(interviewer.name)
                .fontWeight(.medium)
                .lineLimit(1)
            Text(interviewer.domain)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(width: 160, height: 90)
        .background(
            ZStack {
                if isSelected {
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                } else {
                    LinearGradient(
                        colors: [.orange.opacity(0.2), .pink.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
        )
        .foregroundColor(isSelected ? .white : .primary)
        .shadow(color: isSelected ? .blue.opacity(0.3) : .clear, radius: 5, x: 0, y: 2)
    }
}
