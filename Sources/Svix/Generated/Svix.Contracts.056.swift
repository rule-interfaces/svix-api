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

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var connector: Svix.API.App.Endpoint.Connector { get }
            var settingsInternal: Svix.API.App.Endpoint.SettingsInternal { get }
            var secret: Svix.API.App.Endpoint.Secret { get }
            var headers: Svix.API.App.Endpoint.Headers { get }
            var transformation: Svix.API.App.Endpoint.Transformation { get }
            var oauth: Svix.API.App.Endpoint.Oauth { get }
            var ca: Svix.API.App.Endpoint.Ca { get }
            var mtls: Svix.API.App.Endpoint.Mtls { get }
            var stats: Svix.API.App.Endpoint.Stats { get }
            var attemptStats: Svix.API.App.Endpoint.AttemptStats { get }
            var rateLimitStatus: Svix.API.App.Endpoint.RateLimitStatus { get }
            var autoConfig: Svix.API.App.Endpoint.AutoConfig { get }
            var msg: Svix.API.App.Endpoint.Msg { get }
            func get(appId: String, _ query: Svix.API.App.Endpoint.Request.GetAppIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseEndpointOut
            func create(appId: String, _ headers: Svix.API.App.Endpoint.Request.CreateHeaders, _ request: Svix.API.App.Endpoint.Request.Create) async throws(Svix.Failure) -> Svix.EndpointOut
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointOut
            func replace(appId: String, endpointId: String, _ request: Svix.API.App.Endpoint.Request.Replace) async throws(Svix.Failure) -> Svix.EndpointOut
            func update(appId: String, endpointId: String, _ request: Svix.API.App.Endpoint.Request.Update) async throws(Svix.Failure) -> Svix.EndpointOut
            func delete(appId: String, endpointId: String) async throws(Svix.Failure)
            func cancelMsgs(
                appId: String,
                endpointId: String,
                _ headers: Svix.API.App.Endpoint.Request.CancelMsgsHeaders,
                _ request: Svix.API.App.Endpoint.Request.CancelMsgs
            ) async throws(Svix.Failure)
            func replayMissing(
                appId: String,
                endpointId: String,
                _ headers: Svix.API.App.Endpoint.Request.ReplayMissingHeaders,
                _ request: Svix.API.App.Endpoint.Request.ReplayMissing
            ) async throws(Svix.Failure) -> Svix.ReplayOut
            func bulkReplay(
                appId: String,
                endpointId: String,
                _ headers: Svix.API.App.Endpoint.Request.BulkReplayHeaders,
                _ request: Svix.API.App.Endpoint.Request.BulkReplay
            ) async throws(Svix.Failure) -> Svix.ReplayOut
            func recover(
                appId: String,
                endpointId: String,
                _ headers: Svix.API.App.Endpoint.Request.RecoverHeaders,
                _ request: Svix.API.App.Endpoint.Request.Recover
            ) async throws(Svix.Failure) -> Svix.RecoverOut
            func sendExample(
                appId: String,
                endpointId: String,
                _ headers: Svix.API.App.Endpoint.Request.SendExampleHeaders,
                _ request: Svix.API.App.Endpoint.Request.SendExample
            ) async throws(Svix.Failure) -> Svix.MessageOut
        }
    }
}

extension Svix.API.App.Endpoint: HTTP.Interface {}

extension Svix.API.App.Endpoint.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        HTTP.Query.form(Svix.API.App.Endpoint.Request.GetAppIdQueryQuery.self)
    }
}

extension Svix.API.App.Endpoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        HTTP.Header.record(Svix.API.App.Endpoint.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Endpoint.Request.Create.self)
    }
}

extension Svix.API.App.Endpoint.GetAppIdEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
    }
}

extension Svix.API.App.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        HTTP.Body.json(Svix.API.App.Endpoint.Request.Replace.self)
    }
}

extension Svix.API.App.Endpoint.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        HTTP.Body.json(Svix.API.App.Endpoint.Request.Update.self)
    }
}

extension Svix.API.App.Endpoint.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
    }
}

extension Svix.API.App.Endpoint.CancelMsgs: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "cancel-msgs"
        HTTP.Header.record(Svix.API.App.Endpoint.Request.CancelMsgsHeaders.self)
        HTTP.Body.json(Svix.API.App.Endpoint.Request.CancelMsgs.self)
    }
}

extension Svix.API.App.Endpoint.ReplayMissing: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "replay-missing"
        HTTP.Header.record(Svix.API.App.Endpoint.Request.ReplayMissingHeaders.self)
        HTTP.Body.json(Svix.API.App.Endpoint.Request.ReplayMissing.self)
    }
}

extension Svix.API.App.Endpoint.BulkReplay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "bulk-replay"
        HTTP.Header.record(Svix.API.App.Endpoint.Request.BulkReplayHeaders.self)
        HTTP.Body.json(Svix.API.App.Endpoint.Request.BulkReplay.self)
    }
}

extension Svix.API.App.Endpoint.Recover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "recover"
        HTTP.Header.record(Svix.API.App.Endpoint.Request.RecoverHeaders.self)
        HTTP.Body.json(Svix.API.App.Endpoint.Request.Recover.self)
    }
}

extension Svix.API.App.Endpoint.SendExample: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "send-example"
        HTTP.Header.record(Svix.API.App.Endpoint.Request.SendExampleHeaders.self)
        HTTP.Body.json(Svix.API.App.Endpoint.Request.SendExample.self)
    }
}

extension Svix.API.App.Endpoint {
    public enum Request {}
}

extension Svix.API.App.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.App.Endpoint.Request.GetAppIdQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.App.Endpoint.Request.GetAppIdQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.App.Endpoint.Request {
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

extension Svix.API.App.Endpoint.Request {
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
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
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
            channels: [String]? = nil,
            channelsQuery: String? = nil,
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
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.secret = secret
            self.metadata = metadata
            self.headers = headers
        }
    }
}

extension Svix.API.App.Endpoint.Request {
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
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var metadata: [String: String]?

        public init(
            url: String,
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var url: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var metadata: [String: String]?

        public init(
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            url: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.url = url
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Endpoint.Request {
    public struct CancelMsgsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelMsgs: Hashable, Sendable, JSON.Coded {
        @Named("createdBefore")
        public var createdBefore: String

        public init(createdBefore: String) {
            self.createdBefore = createdBefore
        }
    }
}

extension Svix.API.App.Endpoint.Request {
    public struct ReplayMissingHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayMissing: Hashable, Sendable, JSON.Coded {
        public var since: String
        public var until: String?

        public init(since: String, until: String? = nil) {
            self.since = since
            self.until = until
        }
    }
}

extension Svix.API.App.Endpoint.Request {
    public struct BulkReplayHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkReplay: Hashable, Sendable, JSON.Coded {
        public var since: String
        public var until: String?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channel: String?
        public var tag: String?
        public var status: Int64?
        @Named("statusCodeClass")
        public var statusCodeClass: Int64?

        public init(since: String, until: String? = nil, eventTypes: [String]? = nil, channel: String? = nil, tag: String? = nil, status: Int64? = nil, statusCodeClass: Int64? = nil) {
            self.since = since
            self.until = until
            self.eventTypes = eventTypes
            self.channel = channel
            self.tag = tag
            self.status = status
            self.statusCodeClass = statusCodeClass
        }
    }
}

extension Svix.API.App.Endpoint.Request {
    public struct RecoverHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recover: Hashable, Sendable, JSON.Coded {
        public var since: String
        public var until: String?

        public init(since: String, until: String? = nil) {
            self.since = since
            self.until = until
        }
    }
}

extension Svix.API.App.Endpoint.Request {
    public struct SendExampleHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        @Named("exampleIndex")
        public var exampleIndex: Int64?
        public var payload: JSON?

        public init(eventType: String, exampleIndex: Int64? = nil, payload: JSON? = nil) {
            self.eventType = eventType
            self.exampleIndex = exampleIndex
            self.payload = payload
        }
    }
}

extension Svix.API.App.Endpoint.Request.GetAppIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
