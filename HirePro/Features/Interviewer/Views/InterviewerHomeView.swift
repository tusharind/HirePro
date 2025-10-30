import SwiftUI

struct InterviewerHomeView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationStack {
            TabView(selection: $selectedTab) {
                AssignedInterviewsView()
                    .tag(0)
                FeedbackSubmissionView()
                    .tag(1)
                PerformanceSummaryView()
                    .tag(2)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    InterviewerHomeView()
}


