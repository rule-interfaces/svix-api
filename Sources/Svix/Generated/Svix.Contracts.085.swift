public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Destination {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.App.Destination.Secret.Rotate { get }
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.DestinationSecretOut
        }
    }
}

extension Svix.API.App.Destination.Secret: HTTP.Interface {}

extension Svix.API.App.Destination.Secret.Get: HTTP.Operation {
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
