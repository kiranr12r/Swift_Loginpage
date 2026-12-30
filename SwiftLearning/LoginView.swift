import SwiftUI

struct LoginView: View {
    var onSuccess: (Role) -> Void

    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage: String?

    private let login = Login()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer()

            Text("Swift Learning")
                .font(.system(size: 34, weight: .semibold, design: .serif))
                .foregroundStyle(Color(red: 0.12, green: 0.14, blue: 0.16))

            Text("Sign in with email and password.")
                .font(.system(size: 16, weight: .regular, design: .default))
                .foregroundStyle(Color(red: 0.35, green: 0.38, blue: 0.42))
                .padding(.top, 8)

            VStack(spacing: 12) {
                TextField("Email", text: $email)
                    .textContentType(.username)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(14)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                    )

                SecureField("Password", text: $password)
                    .textContentType(.password)
                    .padding(14)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                    )
            }
            .padding(.top, 28)

            if let errorMessage {
                Text(errorMessage)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color(red: 0.72, green: 0.18, blue: 0.16))
                    .padding(.top, 12)
            }

            Button {
                submit()
            } label: {
                Text("Log in")
                    .font(.system(size: 17, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .foregroundStyle(.white)
                    .background(Color(red: 0.12, green: 0.14, blue: 0.16))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding(.top, 20)

            VStack(alignment: .leading, spacing: 6) {
                Text("Demo accounts")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Color(red: 0.35, green: 0.38, blue: 0.42))
                Text("Admin  ·  admin@swiftlearning.app  ·  password")
                Text("Developer  ·  dev@swiftlearning.app  ·  password")
            }
            .font(.system(size: 13, design: .monospaced))
            .foregroundStyle(Color(red: 0.28, green: 0.30, blue: 0.33))
            .padding(.top, 32)

            Spacer()
        }
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(red: 0.96, green: 0.95, blue: 0.93))
    }

    private func submit() {
        switch login.attempt(email: email, password: password) {
        case .success(let role):
            errorMessage = nil
            onSuccess(role)
        case .failure(let failure):
            errorMessage = failure.message
        }
    }
}
