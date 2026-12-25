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

extension Svix.API.OperationalWebhook {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var secret: Svix.API.OperationalWebhook.Endpoint.Secret { get }
            var headers: Svix.API.OperationalWebhook.Endpoint.Headers { get }
            func get(_ query: Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseOperationalWebhookEndpointOut
            func create(
                _ headers: Svix.API.OperationalWebhook.Endpoint.Request.CreateHeaders,
                _ request: Svix.API.OperationalWebhook.Endpoint.Request.Create
            ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut
            func get(endpointId: String) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut
            func replace(endpointId: String, _ request: Svix.API.OperationalWebhook.Endpoint.Request.Replace) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut
            func delete(endpointId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.OperationalWebhook.Endpoint: HTTP.Interface {}

extension Svix.API.OperationalWebhook.Endpoint.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        HTTP.Query.form(Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery.self)
    }
}

extension Svix.API.OperationalWebhook.Endpoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/operational-webhook/endpoint"
        HTTP.Header.record(Svix.API.OperationalWebhook.Endpoint.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.OperationalWebhook.Endpoint.Request.Create.self)
    }
}

extension Svix.API.OperationalWebhook.Endpoint.GetEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/operational-webhook/endpoint"
        \.endpointId
    }
}

extension Svix.API.OperationalWebhook.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        HTTP.Body.json(Svix.API.OperationalWebhook.Endpoint.Request.Replace.self)
    }
}

extension Svix.API.OperationalWebhook.Endpoint.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/operational-webhook/endpoint"
        \.endpointId
    }
}

extension Svix.API.OperationalWebhook.Endpoint {
    public enum Request {}
}

extension Svix.API.OperationalWebhook.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.OperationalWebhook.Endpoint.Request {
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

extension Svix.API.OperationalWebhook.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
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
            url: String,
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

extension Svix.API.OperationalWebhook.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var metadata: [String: String]?

        public init(url: String, description: String? = nil, throttleRate: Int64? = nil, uid: String? = nil, disabled: Bool? = nil, eventTypes: [String]? = nil, metadata: [String: String]? = nil) {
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

extension Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
