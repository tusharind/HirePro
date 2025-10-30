import SwiftUI

// MARK: - Status Badge
struct StatusBadge: View {
    let status: String
    
    var body: some View {
        Text(status.uppercased())
            .font(.caption)
            .fontWeight(.bold)
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(Capsule().fill(statusColor(status)))
            .foregroundColor(.white)
    }
    
    private func statusColor(_ status: String) -> Color {
        switch status.lowercased() {
        case "cleared": return .green
        case "l1": return .orange
        case "l2": return .purple
        case "fitcheck": return .blue
        default: return .gray
        }
    }
}
