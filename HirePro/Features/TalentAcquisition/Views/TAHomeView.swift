import SwiftUI

struct TAHomeView: View {
    @State private var selectedTab: HomeTab = .candidateList

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // MARK: - TA Profile
                TAProfileView(name: "Pooja Gharpure", role: "Talent Acquisition", email: "john.doe@company.com")
                    .padding(.top)

                // MARK: - Tab Switcher
                Picker("Select Tab", selection: $selectedTab) {
                    ForEach(HomeTab.allCases, id: \.self) { tab in
                        Text(tab.title).tag(tab)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                // MARK: - Tab Content
                Group {
                    switch selectedTab {
                    case .candidateList:
                        CandidateListView()

                    case .createCandidate:
                        AddCandidateView()

                    }
                }
                .animation(.easeInOut, value: selectedTab)
                .transition(.opacity)

                Spacer()
            }
            .navigationTitle("TA Dashboard")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Home Tabs
enum HomeTab: CaseIterable {
    case candidateList
    case createCandidate

    var title: String {
        switch self {
        case .candidateList: return "Candidate List"
        case .createCandidate: return "New Candidate"
        }
    }
}

// MARK: - Preview
#Preview {
    TAHomeView()
}

