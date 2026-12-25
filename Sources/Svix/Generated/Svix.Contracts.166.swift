import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.Ingest.Source {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var secret: Svix.API.Ingest.Source.Endpoint.Secret { get }
            var headers: Svix.API.Ingest.Source.Endpoint.Headers { get }
            var transformation: Svix.API.Ingest.Source.Endpoint.Transformation { get }
            func get(sourceId: String, _ query: Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseIngestEndpointOut
            func create(
                sourceId: String,
                _ headers: Svix.API.Ingest.Source.Endpoint.Request.CreateHeaders,
                _ request: Svix.API.Ingest.Source.Endpoint.Request.Create
            ) async throws(Svix.Failure) -> Svix.IngestEndpointOut
            func get(sourceId: String, endpointId: String) async throws(Svix.Failure) -> Svix.IngestEndpointOut
            func replace(sourceId: String, endpointId: String, _ request: Svix.API.Ingest.Source.Endpoint.Request.Replace) async throws(Svix.Failure) -> Svix.IngestEndpointOut
            func delete(sourceId: String, endpointId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint: HTTP.Interface {}

extension Svix.API.Ingest.Source.Endpoint.GetSourceIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        HTTP.Query.form(Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery.self)
    }
}

extension Svix.API.Ingest.Source.Endpoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        HTTP.Header.record(Svix.API.Ingest.Source.Endpoint.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Ingest.Source.Endpoint.Request.Create.self)
    }
}

extension Svix.API.Ingest.Source.Endpoint.GetSourceIdEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
    }
}

extension Svix.API.Ingest.Source.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        HTTP.Body.json(Svix.API.Ingest.Source.Endpoint.Request.Replace.self)
    }
}

extension Svix.API.Ingest.Source.Endpoint.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
    }
}

extension Svix.API.Ingest.Source.Endpoint {
    public enum Request {}
}

extension Svix.API.Ingest.Source.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSourceIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["idempotency-key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("idempotency-key")
            public var idempotencyKey: String?

            public init(idempotencyKey: String? = nil) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        public var secret: String?
        public var metadata: [String: String]?
        public var headers: [String: String]?

        public init(
            url: String,
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            secret: String? = nil,
            metadata: [String: String]? = nil,
            headers: [String: String]? = nil
        ) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.secret = secret
            self.metadata = metadata
            self.headers = headers
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        public var metadata: [String: String]?

        public init(url: String, description: String? = nil, throttleRate: Int64? = nil, uid: String? = nil, disabled: Bool? = nil, metadata: [String: String]? = nil) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.metadata = metadata
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
