import SwiftUI

struct ManagerHomeView: View {
    @State private var selectedTab = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
       
                ManagerHeaderView()
                
                TabView(selection: $selectedTab) {
                   

                    ScheduleInterviewView(candidate: candidate)
                        .tag(0)
                        .tabItem {
                            Label("Schedule", systemImage: "calendar.badge.plus")
                        }
                    
                    ConductGDView()
                        .tag(1)
                        .tabItem {
                            Label("Conduct GD", systemImage: "person.3.fill")
                        }

                }
                .tabViewStyle(.page(indexDisplayMode: .always))
            }
            .navigationTitle("Manager Dashboard")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ManagerHeaderView: View {
    var body: some View {
        HStack {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundStyle(.blue.gradient)

            VStack(alignment: .leading) {
                Text("Hello, Alex")
                    .font(.headline)
                Text("Manager")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }
}

// MARK: - Preview
#Preview {
    ManagerHomeView()
}


