import Testing
@testable import SwiftLearning

struct LoginTests {
    @Test func adminCanLogInWithSeededEmailAndPassword() {
        let login = Login()
        let result = login.attempt(
            email: "admin@swiftlearning.app",
            password: "password"
        )
        #expect(result == .success(.admin))
    }
}
