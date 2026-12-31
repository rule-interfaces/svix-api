import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Headers: Headers.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointHeadersOut
            func replace(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.Headers.Request.Replace) async throws(Svix.Failure)
            func update(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.Headers.Request.Update) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.Endpoint.Headers: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Headers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "headers"
    }
}

extension SvixContracts1.App.Endpoint.Headers.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "headers"
        HTTP.Body.json(SvixContracts1.App.Endpoint.Headers.Request.Replace.self)
    }
}

extension SvixContracts1.App.Endpoint.Headers.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "headers"
        HTTP.Body.json(SvixContracts1.App.Endpoint.Headers.Request.Update.self)
    }
}

extension SvixContracts1.App.Endpoint.Headers {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Headers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]

        public init(headers: [String: String]) {
            self.headers = headers
        }
    }
}

extension SvixContracts1.App.Endpoint.Headers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String?]
        @Named("deleteHeaders")
        public var deleteHeaders: [String]?

        public init(headers: [String: String?], deleteHeaders: [String]? = nil) {
            self.headers = headers
            self.deleteHeaders = deleteHeaders
        }
    }
}
