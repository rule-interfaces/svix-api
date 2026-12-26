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

extension SvixContracts2.OperationalWebhook {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var secret: SvixContracts2.OperationalWebhook.Endpoint.Secret { get }
            var headers: SvixContracts2.OperationalWebhook.Endpoint.Headers { get }
            func get(_ query: SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseOperationalWebhookEndpointOut
            func create(
                _ headers: SvixContracts2.OperationalWebhook.Endpoint.Request.CreateHeaders,
                _ request: SvixContracts2.OperationalWebhook.Endpoint.Request.Create
            ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut
            func get(endpointId: String) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut
            func replace(endpointId: String, _ request: SvixContracts2.OperationalWebhook.Endpoint.Request.Replace) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut
            func delete(endpointId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint: HTTP.Interface {}

extension SvixContracts2.OperationalWebhook.Endpoint.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        HTTP.Query.form(SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery.self)
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/operational-webhook/endpoint"
        HTTP.Header.record(SvixContracts2.OperationalWebhook.Endpoint.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.OperationalWebhook.Endpoint.Request.Create.self)
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.GetEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        \.endpointId
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        HTTP.Body.json(SvixContracts2.OperationalWebhook.Endpoint.Request.Replace.self)
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/operational-webhook/endpoint"
        \.endpointId
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint {
    public enum Request {}
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var secret: String?
        public var metadata: [String: String]?
        public var headers: [String: String]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            secret: String? = nil,
            metadata: [String: String]? = nil,
            headers: [String: String]? = nil
        ) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.secret = secret
            self.metadata = metadata
            self.headers = headers
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var metadata: [String: String]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.metadata = metadata
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
