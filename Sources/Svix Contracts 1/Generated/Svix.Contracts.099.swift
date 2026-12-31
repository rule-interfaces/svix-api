public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Destination.PollingEndpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate { get }
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token: HTTP.Interface {}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "polling-endpoint/token"
    }
}
