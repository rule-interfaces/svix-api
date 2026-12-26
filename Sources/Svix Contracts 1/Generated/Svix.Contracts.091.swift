public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts1.App.Destination.Secret.Rotate { get }
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.DestinationSecretOut
        }
    }
}

extension SvixContracts1.App.Destination.Secret: HTTP.Interface {}

extension SvixContracts1.App.Destination.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "secret"
    }
}
