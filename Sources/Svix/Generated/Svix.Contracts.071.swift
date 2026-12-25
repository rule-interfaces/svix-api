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
    public struct Msg: Msg.Interface, Sendable {
        public protocol Interface {
            var batch: Svix.API.App.Msg.Batch { get }
            var precheck: Svix.API.App.Msg.Precheck { get }
            var content: Svix.API.App.Msg.Content { get }
            var bulkExpunge: Svix.API.App.Msg.BulkExpunge { get }
            var search: Svix.API.App.Msg.Search { get }
            var expungeAllContents: Svix.API.App.Msg.ExpungeAllContents { get }
            var raw: Svix.API.App.Msg.Raw { get }
            var endpoint: Svix.API.App.Msg.Endpoint { get }
            var attempt: Svix.API.App.Msg.Attempt { get }
            func get(appId: String, _ query: Svix.API.App.Msg.Request.GetAppIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseMessageOut
            func create(
                appId: String,
                _ query: Svix.API.App.Msg.Request.CreateQuery,
                _ headers: Svix.API.App.Msg.Request.CreateHeaders,
                _ request: Svix.API.App.Msg.Request.Create
            ) async throws(Svix.Failure) -> Svix.MessageOut
            func get(appId: String, msgId: String, _ query: Svix.API.App.Msg.Request.GetAppIdMsgIdQuery) async throws(Svix.Failure) -> Svix.MessageOut
        }
    }
}

extension Svix.API.App.Msg: HTTP.Interface {}

extension Svix.API.App.Msg.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        HTTP.Query.form(Svix.API.App.Msg.Request.GetAppIdQueryQuery.self)
    }
}

extension Svix.API.App.Msg.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg"
        HTTP.Query.form(Svix.API.App.Msg.Request.CreateQuery.self)
        HTTP.Header.record(Svix.API.App.Msg.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Msg.Request.Create.self)
    }
}

extension Svix.API.App.Msg.GetAppIdMsgId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        HTTP.Query.form(Svix.API.App.Msg.Request.GetAppIdMsgIdQuery.self)
    }
}

extension Svix.API.App.Msg {
    public enum Request {}
}

extension Svix.API.App.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var channel: String?
        public var before: String?
        public var after: String?
        public var withContent: Bool?
        public var tag: String?
        public var eventTypes: [String]?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            channel: String? = nil,
            before: String? = nil,
            after: String? = nil,
            withContent: Bool? = nil,
            tag: String? = nil,
            eventTypes: [String]? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.channel = channel
            self.before = before
            self.after = after
            self.withContent = withContent
            self.tag = tag
            self.eventTypes = eventTypes
        }
    }
}

extension Svix.API.App.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var withContent: Bool?

        public init(withContent: Bool? = nil) {
            self.withContent = withContent
        }
    }
}

extension Svix.API.App.Msg.Request {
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

extension Svix.API.App.Msg.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        public var application: Svix.ApplicationIn?
        public var tags: [String]?
        @Named("transformationsParams")
        public var transformationsParams: Svix.API.App.Msg.Request.Create.TransformationsParams?
        @Named("deliverAt")
        public var deliverAt: String?
        @Named("payloadRetentionPeriod")
        public var payloadRetentionPeriod: Int64?
        @Named("payloadRetentionHours")
        public var payloadRetentionHours: Int64?

        public init(
            eventType: String,
            payload: JSON,
            eventId: String? = nil,
            channels: [String]? = nil,
            application: Svix.ApplicationIn? = nil,
            tags: [String]? = nil,
            transformationsParams: Svix.API.App.Msg.Request.Create.TransformationsParams? = nil,
            deliverAt: String? = nil,
            payloadRetentionPeriod: Int64? = nil,
            payloadRetentionHours: Int64? = nil
        ) {
            self.eventType = eventType
            self.payload = payload
            self.eventId = eventId
            self.channels = channels
            self.application = application
            self.tags = tags
            self.transformationsParams = transformationsParams
            self.deliverAt = deliverAt
            self.payloadRetentionPeriod = payloadRetentionPeriod
            self.payloadRetentionHours = payloadRetentionHours
        }
    }
}

extension Svix.API.App.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdMsgIdQuery: Hashable, Sendable, Form.Coded {
        public var withContent: Bool?

        public init(withContent: Bool? = nil) {
            self.withContent = withContent
        }
    }
}

extension Svix.API.App.Msg.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationsParams: Hashable, Sendable, JSON.Coded {
        public var extra: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(extra: JSON? = nil, additional: [String: JSON] = [:]) {
            self.extra = extra
            self.additional = additional
        }
    }
}
