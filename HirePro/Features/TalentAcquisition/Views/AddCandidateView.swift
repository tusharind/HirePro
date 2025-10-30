import SwiftUI

struct AddCandidateView: View {
    @StateObject private var viewModel = AddCandidateViewModel()
    @EnvironmentObject var session: SessionManager

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // MARK: - Header
                Text("Add Candidate")
                    .font(.title2)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                // MARK: - Form Fields
                VStack(spacing: 16) {
                    CustomTextField(title: "Full Name", text: $viewModel.name, keyboard: .default, capitalization: .words)
                    CustomTextField(title: "Email", text: $viewModel.email, keyboard: .emailAddress, capitalization: .none)
                    CustomTextField(title: "College", text: $viewModel.college, keyboard: .default, capitalization: .words)
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                .shadow(radius: 5)
                .padding(.horizontal)

                // MARK: - Button
                if viewModel.isLoading {
                    ProgressView()
                        .padding()
                } else {
                    Button {
                        Task {
                            if let token = session.token {
                                await viewModel.addCandidate(token: token)
                            }
                        }
                    } label: {
                        Text("Add Candidate")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing))
                            .foregroundColor(.white)
                            .cornerRadius(16)
                            .shadow(color: .blue.opacity(0.3), radius: 5, x: 0, y: 3)
                    }
                    .padding(.horizontal)
                }

                // MARK: - Messages
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }

                if let success = viewModel.successMessage {
                    Text(success)
                        .foregroundColor(.green)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }

                Spacer(minLength: 50)
            }
            .padding(.vertical)
        }
        .navigationTitle("Add Candidate")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Custom TextField Component
struct CustomTextField: View {
    let title: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default
    var capitalization: UITextAutocapitalizationType = .sentences

    var body: some View {
        TextField(title, text: $text)
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
            .keyboardType(keyboard)
            .autocapitalization(capitalization)
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        AddCandidateView()
            .environmentObject(SessionManager())
    }
}

