public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutoConfig: AutoConfig.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.App.Endpoint.AutoConfig.Rotate { get }
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.AutoConfigCensoredOut
            func replace(appId: String, endpointId: String, _ request: Svix.API.App.Endpoint.AutoConfig.Request.Replace) async throws(Svix.Failure) -> Svix.EndpointOut
        }
    }
}

extension Svix.API.App.Endpoint.AutoConfig: HTTP.Interface {}

extension Svix.API.App.Endpoint.AutoConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "auto-config"
    }
}

extension Svix.API.App.Endpoint.AutoConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "auto-config"
        HTTP.Body.json(Svix.API.App.Endpoint.AutoConfig.Request.Replace.self)
    }
}

extension Svix.API.App.Endpoint.AutoConfig {
    public enum Request {}
}

extension Svix.API.App.Endpoint.AutoConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var endpoint: Svix.EndpointIn?
        public var sink: Svix.AutoConfigSinkType?

        public init(endpoint: Svix.EndpointIn? = nil, sink: Svix.AutoConfigSinkType? = nil) {
            self.endpoint = endpoint
            self.sink = sink
        }
    }
}
