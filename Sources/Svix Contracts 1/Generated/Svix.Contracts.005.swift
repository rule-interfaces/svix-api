public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.Auth.App.Poller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts1.Auth.App.Poller.Token.Rotate { get }
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension SvixContracts1.Auth.App.Poller.Token: HTTP.Interface {}

extension SvixContracts1.Auth.App.Poller.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/app"
        \.appId
        "poller"
        \.endpointId
        "token"
    }
}
