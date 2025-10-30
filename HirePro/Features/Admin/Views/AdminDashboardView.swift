import SwiftUI

struct AdminDashboardView: View {
    @State private var selectedTab = 0

    var body: some View {
        NavigationStack {
            TabView {
                OverviewTabView()
                    .tag(0)
                StageBreakdownView()
                    .tag(1)
                SelectionFunnelView()
                    .tag(2)
                AdminDropOffTab()
                    .tag(3)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .navigationTitle("Admin Dashboard")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AdminDashboardView()
}

