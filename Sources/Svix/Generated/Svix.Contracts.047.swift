public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ca: Ca.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointServerCaOut
            func replace(appId: String, endpointId: String, _ request: Svix.API.App.Endpoint.Ca.Request.Replace) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.Endpoint.Ca: HTTP.Interface {}

extension Svix.API.App.Endpoint.Ca.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "ca"
    }
}

extension Svix.API.App.Endpoint.Ca.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "ca"
        HTTP.Body.json(Svix.API.App.Endpoint.Ca.Request.Replace.self)
    }
}

extension Svix.API.App.Endpoint.Ca {
    public enum Request {}
}

extension Svix.API.App.Endpoint.Ca.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cert: String?

        public init(cert: String? = nil) {
            self.cert = cert
        }
    }
}
