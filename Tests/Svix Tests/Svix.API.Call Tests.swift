import Interface
import Standard_Library_Extensions_Test_Support
import Svix
import Testing

extension Svix.API.Call {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Svix.API.Call.Test.Unit {
    @Test(.hang)
    func `a user names a call type and calls through the public import`() async throws {
        let call: Svix.API.Call = .health(.get(.init()))
        let svix = Svix.API(sending: { _ in HTTP.Router.Response(status: .noContent) })

        #expect(try Svix.API.router.request(for: call).target.reference == "/api/v1/health")
        try await svix.health.get()
    }
}
