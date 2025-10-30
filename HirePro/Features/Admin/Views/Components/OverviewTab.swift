import Charts
import SwiftUI

struct OverviewTabView: View {
   
    private let totalCandidates = 250
    private let currentBatch = 60
    private let userCounts = ["TA": 8, "Manager": 3, "Admin": 1]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // MARK: - Summary Cards
                HStack(spacing: 16) {
                    MetricCard(
                        title: "Total Candidates",
                        value: "\(totalCandidates)"
                    )
                    MetricCard(title: "Current Batch", value: "\(currentBatch)")
                }

                // MARK: - User Count
                VStack(alignment: .leading, spacing: 12) {
                    Text("Users")
                        .font(.headline)

                    HStack {
                        ForEach(
                            userCounts.sorted(by: { $0.key < $1.key }),
                            id: \.key
                        ) { key, value in
                            VStack(spacing: 6) {
                                Text(key)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text("\(value)")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }

                // MARK: - Status Pie Chart
                VStack(alignment: .leading, spacing: 12) {
                    Text("Status Summary")
                        .font(.headline)

                    Chart(statusData) { item in
                        SectorMark(
                            angle: .value("Count", item.count),
                            innerRadius: .ratio(0.5),
                            angularInset: 2
                        )
                        .foregroundStyle(by: .value("Status", item.status))
                    }
                    .frame(height: 250)
                }
            }
            .padding()
        }
    }
}

// MARK: - Preview
#Preview {
    OverviewTabView()
        .background(Color(.systemGroupedBackground))
}

let statusData: [StatusStat] = [
    .init(status: "Cleared", count: 120),
    .init(status: "Pending", count: 80),
    .init(status: "Rejected", count: 50),
]
struct StatusStat: Identifiable {
    let id = UUID()
    let status: String
    let count: Int
}
