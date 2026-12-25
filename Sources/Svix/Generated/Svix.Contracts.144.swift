public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.OperationalWebhook.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.OperationalWebhook.Endpoint.Secret.Rotate { get }
            func get(endpointId: String) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointSecretOut
        }
    }
}

extension Svix.API.OperationalWebhook.Endpoint.Secret: HTTP.Interface {}

extension Svix.API.OperationalWebhook.Endpoint.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        "secret"
    }
}
