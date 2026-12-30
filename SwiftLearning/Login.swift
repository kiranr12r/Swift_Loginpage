public enum Role: Equatable, Sendable {
    case admin
    case developer
}

public enum LoginFailure: Equatable, Sendable {
    case invalidEmailOrPassword

    public var message: String {
        "Invalid email or password."
    }
}

public struct Login: Sendable {
    public init() {}

    public func attempt(email: String, password: String) -> Result<Role, LoginFailure> {
        switch (email, password) {
        case ("admin@swiftlearning.app", "password"):
            return .success(.admin)
        case ("dev@swiftlearning.app", "password"):
            return .success(.developer)
        default:
            return .failure(.invalidEmailOrPassword)
        }
    }
}
