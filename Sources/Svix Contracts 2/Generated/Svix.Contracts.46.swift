public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts2.OperationalWebhook.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate { get }
            func get(endpointId: String) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointSecretOut
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret: HTTP.Interface {}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        "secret"
    }
}
