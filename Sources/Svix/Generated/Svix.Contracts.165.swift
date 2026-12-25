public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.Ingest.Source.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformation: Transformation.Interface, Sendable {
        public protocol Interface {
            func get(sourceId: String, endpointId: String) async throws(Svix.Failure) -> Svix.IngestEndpointTransformationOut
            func update(sourceId: String, endpointId: String, _ request: Svix.API.Ingest.Source.Endpoint.Transformation.Request.Update) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint.Transformation: HTTP.Interface {}

extension Svix.API.Ingest.Source.Endpoint.Transformation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        "transformation"
    }
}

extension Svix.API.Ingest.Source.Endpoint.Transformation.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        "transformation"
        HTTP.Body.json(Svix.API.Ingest.Source.Endpoint.Transformation.Request.Update.self)
    }
}

extension Svix.API.Ingest.Source.Endpoint.Transformation {
    public enum Request {}
}

extension Svix.API.Ingest.Source.Endpoint.Transformation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var enabled: Bool?
        public var variables: [String: String]?

        public init(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil) {
            self.code = code
            self.enabled = enabled
            self.variables = variables
        }
    }
}
