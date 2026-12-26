public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whoami: Whoami.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Svix.Failure) -> Svix.WhoamiOut
        }
    }
}

extension SvixContracts1.Auth.Whoami: HTTP.Interface {}

extension SvixContracts1.Auth.Whoami.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/whoami"
    }
}
