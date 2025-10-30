import SwiftUI

struct CandidateCard: View {
    let candidate: Candidate

    var body: some View {
        VStack(spacing: 8) {
            Text(candidate.name)
                .font(.title2)
                .fontWeight(.bold)
            Text("Current Status: \(candidate.status)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [.blue.opacity(0.2), .purple.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .shadow(radius: 5)
        .padding(.horizontal)
    }
}
