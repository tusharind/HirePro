import SwiftUI

struct RootView: View {
    @EnvironmentObject var session: SessionManager

    var body: some View {
        Group {
            if session.isLoggedIn {
                switch session.userRole {
                case .talentAcquisition:
                    TAHomeView()
                case .manager:
                    ManagerHomeView()
                case .admin:
                    AdminDashboardView()
                case .interviewer:
                    InterviewerHomeView()
                default: LoginView()
                }
            } else {
                LoginView()
            }
        }
        .animation(.easeInOut, value: session.isLoggedIn)
    }
}
