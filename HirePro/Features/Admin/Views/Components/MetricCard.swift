import SwiftUI

struct MetricCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .gray.opacity(0.15), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    HStack {
        MetricCard(title: "Total Candidates", value: "120")
        MetricCard(title: "Selected", value: "34")
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

