import SwiftUI

struct ProfileHeader: View {
    let candidate: CandidateItem
    let imageURL: URL?

    var body: some View {
        VStack(spacing: 12) {
            AsyncProfileImage(url: imageURL)
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                .shadow(radius: 5)

            Text(candidate.name)
                .font(.title2)
                .fontWeight(.bold)

            Text(candidate.email)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            StatusBadge(status: candidate.status)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
        )
        .padding(.horizontal)
    }
}
