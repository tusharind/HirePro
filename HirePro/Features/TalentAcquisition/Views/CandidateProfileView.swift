import SwiftUI

struct CandidateProfileView: View {
    let candidate: CandidateItem
    let imageURL: URL?

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // MARK: - Profile Header
                ProfileHeader(candidate: candidate, imageURL: URL(string: ""))

                // MARK: - Interview Stage
                CardView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Interview Stage")
                            .font(.headline)
                            .foregroundColor(.primary)

                        StageProgressView(currentStage: candidate.stage)
                    }
                    .padding()
                }

                // MARK: - Contact Info
                CardView {
                    ContactInfoView(
                        email: candidate.email,
                        phone: "123-456-7890"
                    )
                    .padding()
                }

                Spacer(minLength: 30)
            }
            .padding(.vertical)
        }
        .navigationTitle("Candidate Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Contact Info
struct ContactInfoView: View {
    let email: String
    let phone: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Contact Information")
                .font(.headline)
                .foregroundColor(.primary)

            ContactRow(icon: "envelope.fill", text: email)
            ContactRow(icon: "phone.fill", text: phone)
        }
    }
}

struct ContactRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
            Text(text)
                .foregroundColor(.secondary)
        }
    }
}
