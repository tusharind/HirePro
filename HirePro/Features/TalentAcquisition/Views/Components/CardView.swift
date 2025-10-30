import SwiftUI

// MARK: - Reusable Card Style
struct CardView<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial)
                    .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 3)
            )
            .padding(.horizontal)
    }
}

// MARK: - Card Modifier
extension View {
    func cardStyle(radius: CGFloat = 16, shadow: CGFloat = 5, opacity: Double = 0.2) -> some View {
        self.background(
            RoundedRectangle(cornerRadius: radius)
                .fill(.ultraThinMaterial)
                .shadow(color: .gray.opacity(opacity), radius: shadow, x: 0, y: 3)
        )
    }
}
