import SwiftUI

struct DatePickerCard: View {
    @Binding var selectedDate: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Select Date & Time")
                .font(.headline)

            DatePicker(
                "Interview Date",
                selection: $selectedDate,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.graphical)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(
                        colors: [.green.opacity(0.2), .yellow.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
            )
            .padding(.top, 8)
        }
        .padding(.horizontal)
    }
}
