import SwiftUI
import Charts

struct StageBreakdownView: View {
        var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Stage-wise Breakdown")
                    .font(.headline)
                
                Chart(stageData) { item in
                    BarMark(
                        x: .value("Stage", item.stage),
                        y: .value("Count", item.count)
                    )
                    .foregroundStyle(Color.accentColor.gradient)
                    .cornerRadius(5)
                }
                .frame(height: 300)
            }
            .padding()
        }
    }
}

#Preview {
    StageBreakdownView()
}

