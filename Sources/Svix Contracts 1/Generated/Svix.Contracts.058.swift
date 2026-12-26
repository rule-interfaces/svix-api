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
    public struct AutoConfig: AutoConfig.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts1.App.Endpoint.AutoConfig.Rotate { get }
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.AutoConfigCensoredOut
            func replace(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.AutoConfig.Request.Replace) async throws(Svix.Failure) -> Svix.EndpointOut
        }
    }
}

extension SvixContracts1.App.Endpoint.AutoConfig: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.AutoConfig.Get: HTTP.Operation {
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

extension SvixContracts1.App.Endpoint.AutoConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "auto-config"
        HTTP.Body.json(SvixContracts1.App.Endpoint.AutoConfig.Request.Replace.self)
    }
}

extension SvixContracts1.App.Endpoint.AutoConfig {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.AutoConfig.Request {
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
