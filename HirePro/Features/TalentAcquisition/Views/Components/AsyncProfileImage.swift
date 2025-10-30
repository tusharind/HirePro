import SwiftUI

// MARK: - Async Image with Fallback
struct AsyncProfileImage: View {
    let url: URL?
    
    var body: some View {
        if let url = url {
            AsyncImage(url: url) { phase in
                switch phase {
                case .empty: ProgressView()
                    .frame(width: 120, height: 120)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                case .failure: fallback
                @unknown default: fallback
                }
            }
        } else {
            fallback
        }
    }
    
    private var fallback: some View {
        Image(systemName: "person.circle.fill")
            .resizable()
            .frame(width: 120, height: 120)
            .foregroundStyle(.blue.gradient)
    }
}
