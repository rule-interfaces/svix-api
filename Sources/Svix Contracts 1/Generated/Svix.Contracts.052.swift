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
    public struct Ca: Ca.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointServerCaOut
            func replace(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.Ca.Request.Replace) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.Endpoint.Ca: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Ca.Get: HTTP.Operation {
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

extension SvixContracts1.App.Endpoint.Ca.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "ca"
        HTTP.Body.json(SvixContracts1.App.Endpoint.Ca.Request.Replace.self)
    }
}

extension SvixContracts1.App.Endpoint.Ca {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Ca.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cert: String?

        public init(cert: String? = nil) {
            self.cert = cert
        }
    }
}
