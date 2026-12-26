public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Msg: Msg.Interface, Sendable {
        public protocol Interface {
            var batch: SvixContracts1.App.Msg.Batch { get }
            var precheck: SvixContracts1.App.Msg.Precheck { get }
            var content: SvixContracts1.App.Msg.Content { get }
            var bulkExpunge: SvixContracts1.App.Msg.BulkExpunge { get }
            var search: SvixContracts1.App.Msg.Search { get }
            var expungeAllContents: SvixContracts1.App.Msg.ExpungeAllContents { get }
            var raw: SvixContracts1.App.Msg.Raw { get }
            var endpoint: SvixContracts1.App.Msg.Endpoint { get }
            var attempt: SvixContracts1.App.Msg.Attempt { get }
            func get(appId: String, _ query: SvixContracts1.App.Msg.Request.GetAppIdQuery) async throws(Svix.Failure) -> Svix.ListResponseMessageOut
            func create(
                appId: String,
                _ query: SvixContracts1.App.Msg.Request.CreateQuery,
                _ headers: SvixContracts1.App.Msg.Request.CreateHeaders,
                _ request: SvixContracts1.App.Msg.Request.Create
            ) async throws(Svix.Failure) -> Svix.MessageOut
            func get(appId: String, msgId: String, _ query: SvixContracts1.App.Msg.Request.GetAppIdMsgIdQuery) async throws(Svix.Failure) -> Svix.MessageOut
        }
    }
}

extension SvixContracts1.App.Msg: HTTP.Interface {}

extension SvixContracts1.App.Msg.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        HTTP.Query.form(SvixContracts1.App.Msg.Request.GetAppIdQuery.self)
    }
}

extension SvixContracts1.App.Msg.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg"
        HTTP.Query.form(SvixContracts1.App.Msg.Request.CreateQuery.self)
        HTTP.Header.record(SvixContracts1.App.Msg.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Msg.Request.Create.self)
    }
}

extension SvixContracts1.App.Msg.GetAppIdMsgId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        HTTP.Query.form(SvixContracts1.App.Msg.Request.GetAppIdMsgIdQuery.self)
    }
}

extension SvixContracts1.App.Msg {
    public enum Request {}
}

extension SvixContracts1.App.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var channel: String?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var withContent: Bool?
        public var tag: String?
        public var eventTypes: [String]?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            channel: String? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension SvixContracts1.App.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var withContent: Bool?

        public init(withContent: Bool? = nil) {
            self.withContent = withContent
        }
    }
}

extension SvixContracts1.App.Msg.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Msg.Request {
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
        public var transformationsParams: SvixContracts1.App.Msg.Request.Create.TransformationsParams?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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
            transformationsParams: SvixContracts1.App.Msg.Request.Create.TransformationsParams? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension SvixContracts1.App.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdMsgIdQuery: Hashable, Sendable, Form.Coded {
        public var withContent: Bool?

        public init(withContent: Bool? = nil) {
            self.withContent = withContent
        }
    }
}

extension SvixContracts1.App.Msg.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Msg.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Msg.Request.Create {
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
