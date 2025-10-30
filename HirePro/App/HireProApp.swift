import SwiftUI

@main
struct HiringManagerApp: App {

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(SessionManager.shared) 
                .task {
                    SessionManager.shared.restoreSession()
                }
        }
    }
}


