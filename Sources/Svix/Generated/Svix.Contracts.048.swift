public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mtls: Mtls.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointMtlsOut
            func replace(appId: String, endpointId: String, _ request: Svix.API.App.Endpoint.Mtls.Request.Replace) async throws(Svix.Failure)
            func delete(appId: String, endpointId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.Endpoint.Mtls: HTTP.Interface {}

extension Svix.API.App.Endpoint.Mtls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "mtls"
    }
}

extension Svix.API.App.Endpoint.Mtls.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "mtls"
        HTTP.Body.json(Svix.API.App.Endpoint.Mtls.Request.Replace.self)
    }
}

extension Svix.API.App.Endpoint.Mtls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "mtls"
    }
}

extension Svix.API.App.Endpoint.Mtls {
    public enum Request {}
}

extension Svix.API.App.Endpoint.Mtls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var identity: String

        public init(identity: String) {
            self.identity = identity
        }
    }
}
