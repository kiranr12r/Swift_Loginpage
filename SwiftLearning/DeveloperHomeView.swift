import SwiftUI

struct DeveloperHomeView: View {
    var onLogOut: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Developer")
                .font(.system(size: 34, weight: .semibold, design: .serif))
            Text("You are a Developer.")
                .font(.system(size: 17))
                .foregroundStyle(Color(red: 0.35, green: 0.38, blue: 0.42))

            Button("Log out", action: onLogOut)
                .padding(.top, 16)

            Spacer()
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(red: 0.96, green: 0.95, blue: 0.93))
    }
}
