import Testing
@testable import SwiftLearning

struct LoginTests {
    let login = Login()

    @Test func adminCanLogInWithSeededEmailAndPassword() {
        let result = login.attempt(
            email: "admin@swiftlearning.app",
            password: "password"
        )
        #expect(result == .success(.admin))
    }

    @Test func developerCanLogInWithSeededEmailAndPassword() {
        let result = login.attempt(
            email: "dev@swiftlearning.app",
            password: "password"
        )
        #expect(result == .success(.developer))
    }

    @Test func wrongPasswordIsInvalidEmailOrPassword() {
        let result = login.attempt(
            email: "admin@swiftlearning.app",
            password: "wrong"
        )
        #expect(result == .failure(.invalidEmailOrPassword))
        #expect(LoginFailure.invalidEmailOrPassword.message == "Invalid email or password.")
    }

    @Test func unknownEmailIsInvalidEmailOrPassword() {
        let result = login.attempt(
            email: "nobody@swiftlearning.app",
            password: "password"
        )
        #expect(result == .failure(.invalidEmailOrPassword))
    }
}
