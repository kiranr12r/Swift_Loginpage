import SwiftUI

struct RootView: View {
    @State private var session: Role?

    var body: some View {
        Group {
            switch session {
            case .none:
                LoginView(onSuccess: { session = $0 })
            case .admin:
                AdminHomeView(onLogOut: { session = nil })
            case .developer:
                DeveloperHomeView(onLogOut: { session = nil })
            }
        }
    }
}
