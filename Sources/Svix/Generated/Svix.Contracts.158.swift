public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Health: HTTP.Interface {}

extension Svix.API.Health.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/health"
    }
}
