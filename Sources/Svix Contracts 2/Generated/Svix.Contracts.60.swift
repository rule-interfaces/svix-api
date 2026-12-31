public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Svix_Types

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Health: HTTP.Interface {}

extension SvixContracts2.Health.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/health"
    }
}
