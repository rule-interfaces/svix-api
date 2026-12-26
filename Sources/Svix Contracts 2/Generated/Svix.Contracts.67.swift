public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Ingest.Source {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var secret: SvixContracts2.Ingest.Source.Endpoint.Secret { get }
            var headers: SvixContracts2.Ingest.Source.Endpoint.Headers { get }
            var transformation: SvixContracts2.Ingest.Source.Endpoint.Transformation { get }
            func get(sourceId: String, _ query: SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery) async throws(Svix.Failure) -> Svix.ListResponseIngestEndpointOut
            func create(
                sourceId: String,
                _ headers: SvixContracts2.Ingest.Source.Endpoint.Request.CreateHeaders,
                _ request: SvixContracts2.Ingest.Source.Endpoint.Request.Create
            ) async throws(Svix.Failure) -> Svix.IngestEndpointOut
            func get(sourceId: String, endpointId: String) async throws(Svix.Failure) -> Svix.IngestEndpointOut
            func replace(sourceId: String, endpointId: String, _ request: SvixContracts2.Ingest.Source.Endpoint.Request.Replace) async throws(Svix.Failure) -> Svix.IngestEndpointOut
            func delete(sourceId: String, endpointId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Ingest.Source.Endpoint: HTTP.Interface {}

extension SvixContracts2.Ingest.Source.Endpoint.GetSourceIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        HTTP.Query.form(SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery.self)
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        HTTP.Header.record(SvixContracts2.Ingest.Source.Endpoint.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Ingest.Source.Endpoint.Request.Create.self)
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.GetSourceIdEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        HTTP.Body.json(SvixContracts2.Ingest.Source.Endpoint.Request.Replace.self)
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
    }
}

extension SvixContracts2.Ingest.Source.Endpoint {
    public enum Request {}
}

extension SvixContracts2.Ingest.Source.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSourceIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        public var secret: String?
        public var metadata: [String: String]?
        public var headers: [String: String]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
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

extension SvixContracts2.Ingest.Source.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        public var metadata: [String: String]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, description: String? = nil, throttleRate: Int64? = nil, uid: String? = nil, disabled: Bool? = nil, metadata: [String: String]? = nil) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.metadata = metadata
        }
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.Ingest.Source.Endpoint.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Ingest.Source.Endpoint.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
