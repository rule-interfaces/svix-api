public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.OperationalWebhook.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Headers: Headers.Interface, Sendable {
        public protocol Interface {
            func get(endpointId: String) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointHeadersOut
            func replace(endpointId: String, _ request: SvixContracts2.OperationalWebhook.Endpoint.Headers.Request.Replace) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Headers: HTTP.Interface {}

extension SvixContracts2.OperationalWebhook.Endpoint.Headers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        "headers"
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Headers.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        "headers"
        HTTP.Body.json(SvixContracts2.OperationalWebhook.Endpoint.Headers.Request.Replace.self)
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Headers {
    public enum Request {}
}

extension SvixContracts2.OperationalWebhook.Endpoint.Headers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]

        public init(headers: [String: String]) {
            self.headers = headers
        }
    }
}
