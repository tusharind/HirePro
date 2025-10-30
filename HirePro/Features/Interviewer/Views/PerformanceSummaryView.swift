import Charts
import SwiftUI

struct PerformanceSummaryView: View {
    // MARK: - Mock Data
    let totalInterviews = 15
    let completedInterviews = 10
    let pendingInterviews = 5

    let ratingsData: [RatingStat] = [
        .init(score: 1, count: 1),
        .init(score: 2, count: 2),
        .init(score: 3, count: 3),
        .init(score: 4, count: 2),
        .init(score: 5, count: 2),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // MARK: - Title
                Text("Performance Summary")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top, 8)

                Divider()
                    .padding(.horizontal)

                // MARK: - Summary Cards
                HStack(spacing: 16) {
                    SummaryCard(
                        title: "Total Interviews",
                        value: "\(totalInterviews)"
                    )
                    SummaryCard(
                        title: "Completed",
                        value: "\(completedInterviews)"
                    )
                    SummaryCard(title: "Pending", value: "\(pendingInterviews)")
                }
                .padding(.horizontal)

                // MARK: - Ratings Distribution
                VStack(alignment: .leading, spacing: 12) {
                    Text("Ratings Distribution")
                        .font(.headline)

                    Chart(ratingsData) { item in
                        BarMark(
                            x: .value("Score", item.score),
                            y: .value("Count", item.count)
                        )
                        .foregroundStyle(Color.accentColor.gradient)
                        .cornerRadius(5)
                    }
                    .frame(height: 250)
                }
                .padding(.horizontal)

                // MARK: - Average Rating
                VStack(alignment: .leading, spacing: 4) {
                    Text("Average Rating")
                        .font(.headline)
                    Text(String(format: "%.1f / 5", averageRating()))
                        .font(.title2)
                        .fontWeight(.bold)
                }
                .padding(.horizontal)

                Spacer(minLength: 50)
            }
        }
    }

    // MARK: - Helpers
    private func averageRating() -> Double {
        guard !ratingsData.isEmpty else { return 0 }
        let totalScores = ratingsData.reduce(0) { $0 + ($1.score * $1.count) }
        let totalCount = ratingsData.reduce(0) { $0 + $1.count }
        return Double(totalScores) / Double(totalCount)
    }
}

// MARK: - Preview
#Preview {
    PerformanceSummaryView()
}
