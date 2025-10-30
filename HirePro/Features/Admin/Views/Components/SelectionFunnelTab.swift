import Charts
import SwiftUI

struct SelectionFunnelView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Text("Selection Funnel")
                    .font(.headline)

                Chart(stageData) { item in
                    LineMark(
                        x: .value("Stage", item.stage),
                        y: .value("Count", item.count)
                    )
                    PointMark(
                        x: .value("Stage", item.stage),
                        y: .value("Count", item.count)
                    )
                }
                .frame(height: 300)

                Text("Conversion rates between stages")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

#Preview {
    SelectionFunnelView()
}

let stageData: [StageStat] = [
    .init(stage: "GD", count: 50),
    .init(stage: "L1", count: 40),
    .init(stage: "L2", count: 30),
    .init(stage: "FitCheck", count: 20),
    .init(stage: "Final", count: 15),
    .init(stage: "Selected", count: 10),
    .init(stage: "Rejected", count: 35),
]

struct StageStat: Identifiable {
    let id = UUID()
    let stage: String
    let count: Int
}
