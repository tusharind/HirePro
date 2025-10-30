import SwiftUI

struct FeedbackSlider: View {
    let title: String
    @Binding var value: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                Spacer()
                Text(String(format: "%.1f", value))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Slider(value: $value, in: 1...5, step: 0.1)
                .tint(.blue)
        }
        .padding(.vertical, 4)
    }
}
