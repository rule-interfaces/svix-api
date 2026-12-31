public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Ingest.Source.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Headers: Headers.Interface, Sendable {
        public protocol Interface {
            func get(sourceId: String, endpointId: String) async throws(Svix.Failure) -> Svix.IngestEndpointHeadersOut
            func replace(sourceId: String, endpointId: String, _ request: SvixContracts2.Ingest.Source.Endpoint.Headers.Request.Replace) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Headers: HTTP.Interface {}

extension SvixContracts2.Ingest.Source.Endpoint.Headers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        "headers"
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Headers.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        "headers"
        HTTP.Body.json(SvixContracts2.Ingest.Source.Endpoint.Headers.Request.Replace.self)
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Headers {
    public enum Request {}
}

extension SvixContracts2.Ingest.Source.Endpoint.Headers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]

        public init(headers: [String: String]) {
            self.headers = headers
        }
    }
}
