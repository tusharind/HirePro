import SwiftUI

struct CandidateListView: View {
    @StateObject private var viewModel = CandidateListViewModel()
    @EnvironmentObject var session: SessionManager

    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading candidates…")
                        .padding()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                } else {
                    List(viewModel.candidates) { candidate in
                        NavigationLink {
                            //CandidateDetailView(candidate: candidate)
                            CandidateProfileView(candidate: candidate, imageURL: URL(string: ""))

                        } label: {
                            CandidateRowView(candidate: candidate)
                        }
                        .listRowBackground(Color(.systemBackground))
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Candidates")
            .navigationBarTitleDisplayMode(.large)
            .task {
                viewModel.token = session.token
                await viewModel.fetchCandidates()
            }
        }
    }
}

// MARK: - Candidate Row
struct CandidateRowView: View {
    let candidate: CandidateItem

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(candidate.name)
                    .font(.headline)
                Text(candidate.email)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()

            Text(candidate.status)
                .font(.subheadline)
                .foregroundColor(
                    candidate.status == "Cleared" ? .green : .orange
                )
                .frame(width: 80, alignment: .trailing)
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Candidate Detail
struct CandidateDetailView: View {
    let candidate: CandidateItem

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(candidate.name)
                    .font(.largeTitle)
                    .fontWeight(.semibold)

                Text("Status: \(candidate.status)")
                    .font(.title3)
                    .foregroundColor(
                        candidate.status == "Cleared" ? .green : .orange
                    )

                Text("Email: \(candidate.email)")
                    .font(.body)
                    .foregroundColor(.secondary)

                Text("College: \(candidate.college)")
                    .font(.body)
                    .foregroundColor(.secondary)

                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity)
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

