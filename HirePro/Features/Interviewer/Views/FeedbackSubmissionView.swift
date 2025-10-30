import SwiftUI

struct FeedbackSubmissionView: View {
    @State private var communication: Double = 3.0
    @State private var technical: Double = 4.0
    @State private var cultureFit: Double = 3.0
    @State private var comments = ""

    var body: some View {
        Form {
            // MARK: - Scores Section
            Section(header: Text("Scores")) {
                FeedbackSlider(title: "Communication", value: $communication)
                FeedbackSlider(title: "Technical Skill", value: $technical)
                FeedbackSlider(title: "Culture Fit", value: $cultureFit)
            }

            // MARK: - Comments Section
            Section(header: Text("Comments")) {
                TextEditor(text: $comments)
                    .frame(height: 100)
            }

            // MARK: - Submit Section
            Section {
                Button("Submit Feedback") {
                    // async POST call to backend
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)

            }
        }
        .navigationTitle("Submit Feedback")
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        FeedbackSubmissionView()
    }
}
