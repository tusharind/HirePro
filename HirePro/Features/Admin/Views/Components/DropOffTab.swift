import SwiftUI
import Charts

struct AdminDropOffTab: View {

    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                Text("Drop-off Analysis")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .padding(.bottom, 4)
                
                Chart(stageData) { item in
                    BarMark(
                        x: .value("Stage", item.stage),
                        y: .value("Drop Count", item.count)
                    )
                    .foregroundStyle(.red.gradient)
                }
                .frame(height: 300)
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 3)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Insight")
                        .font(.headline)
                    Text("Most candidates drop at **L2 stage (38%)**.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    Text("Recommendation")
                        .font(.headline)
                        .padding(.top, 4)
                    Text("Review L2 evaluation criteria and ensure interviewer feedback consistency.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 4)
            }
            .padding()
        }
        .navigationTitle("Drop-off Analysis")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AdminDropOffTab()
    }
}

