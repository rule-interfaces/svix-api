public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var connector: SvixContracts1.App.Endpoint.Connector { get }
            var settingsInternal: SvixContracts1.App.Endpoint.SettingsInternal { get }
            var secret: SvixContracts1.App.Endpoint.Secret { get }
            var headers: SvixContracts1.App.Endpoint.Headers { get }
            var transformation: SvixContracts1.App.Endpoint.Transformation { get }
            var oauth: SvixContracts1.App.Endpoint.Oauth { get }
            var ca: SvixContracts1.App.Endpoint.Ca { get }
            var mtls: SvixContracts1.App.Endpoint.Mtls { get }
            var stats: SvixContracts1.App.Endpoint.Stats { get }
            var attemptStats: SvixContracts1.App.Endpoint.AttemptStats { get }
            var rateLimitStatus: SvixContracts1.App.Endpoint.RateLimitStatus { get }
            var autoConfig: SvixContracts1.App.Endpoint.AutoConfig { get }
            var msg: SvixContracts1.App.Endpoint.Msg { get }
            func get(appId: String, _ query: SvixContracts1.App.Endpoint.Request.GetAppIdQuery) async throws(Svix.Failure) -> Svix.ListResponseEndpointOut
            func create(
                appId: String,
                _ headers: SvixContracts1.App.Endpoint.Request.CreateHeaders,
                _ request: SvixContracts1.App.Endpoint.Request.Create
            ) async throws(Svix.Failure) -> Svix.EndpointOut
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointOut
            func replace(
                appId: String,
                endpointId: String,
                _ request: SvixContracts1.App.Endpoint.Request.Replace
            ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.EndpointOut>
            func update(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.Request.Update) async throws(Svix.Failure) -> Svix.EndpointOut
            func delete(appId: String, endpointId: String) async throws(Svix.Failure)
            func cancelMsgs(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Request.CancelMsgsHeaders,
                _ request: SvixContracts1.App.Endpoint.Request.CancelMsgs
            ) async throws(Svix.Failure)
            func replayMissing(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Request.ReplayMissingHeaders,
                _ request: SvixContracts1.App.Endpoint.Request.ReplayMissing
            ) async throws(Svix.Failure) -> Svix.ReplayOut
            func bulkReplay(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Request.BulkReplayHeaders,
                _ request: SvixContracts1.App.Endpoint.Request.BulkReplay
            ) async throws(Svix.Failure) -> Svix.ReplayOut
            func recover(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Request.RecoverHeaders,
                _ request: SvixContracts1.App.Endpoint.Request.Recover
            ) async throws(Svix.Failure) -> Svix.RecoverOut
            func sendExample(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Request.SendExampleHeaders,
                _ request: SvixContracts1.App.Endpoint.Request.SendExample
            ) async throws(Svix.Failure) -> Svix.MessageOut
        }
    }
}

extension SvixContracts1.App.Endpoint: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        HTTP.Query.form(SvixContracts1.App.Endpoint.Request.GetAppIdQuery.self)
    }
}

extension SvixContracts1.App.Endpoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.Create.self)
    }
}

extension SvixContracts1.App.Endpoint.GetAppIdEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
    }
}

extension SvixContracts1.App.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.EndpointOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.EndpointOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts1.App.Endpoint.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.Update.self)
    }
}

extension SvixContracts1.App.Endpoint.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
    }
}

extension SvixContracts1.App.Endpoint.CancelMsgs: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "cancel-msgs"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Request.CancelMsgsHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.CancelMsgs.self)
    }
}

extension SvixContracts1.App.Endpoint.ReplayMissing: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "replay-missing"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Request.ReplayMissingHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.ReplayMissing.self)
    }
}

extension SvixContracts1.App.Endpoint.BulkReplay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "bulk-replay"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Request.BulkReplayHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.BulkReplay.self)
    }
}

extension SvixContracts1.App.Endpoint.Recover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "recover"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Request.RecoverHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.Recover.self)
    }
}

extension SvixContracts1.App.Endpoint.SendExample: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "send-example"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Request.SendExampleHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Request.SendExample.self)
    }
}

extension SvixContracts1.App.Endpoint {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.App.Endpoint.Request.GetAppIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.App.Endpoint.Request.GetAppIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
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
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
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

extension SvixContracts1.App.Endpoint.Request {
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
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var metadata: [String: String]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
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

extension SvixContracts1.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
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
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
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

extension SvixContracts1.App.Endpoint.Request {
    public struct CancelMsgsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelMsgs: Hashable, Sendable, JSON.Coded {
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.createdBefore = createdBefore
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    public struct ReplayMissingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayMissing: Hashable, Sendable, JSON.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.since = since
            self.until = until
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    public struct BulkReplayHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkReplay: Hashable, Sendable, JSON.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channel: String?
        public var tag: String?
        public var status: Int64?
        @Named("statusCodeClass")
        public var statusCodeClass: Int64?

        public init(
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventTypes: [String]? = nil,
            channel: String? = nil,
            tag: String? = nil,
            status: Int64? = nil,
            statusCodeClass: Int64? = nil
        ) {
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

extension SvixContracts1.App.Endpoint.Request {
    public struct RecoverHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recover: Hashable, Sendable, JSON.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.since = since
            self.until = until
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    public struct SendExampleHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        @Named("exampleIndex")
        public var exampleIndex: UInt?
        public var payload: JSON?

        public init(eventType: String, exampleIndex: UInt? = nil, payload: JSON? = nil) {
            self.eventType = eventType
            self.exampleIndex = exampleIndex
            self.payload = payload
        }
    }
}

extension SvixContracts1.App.Endpoint.Request.GetAppIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.App.Endpoint.Request.GetAppIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.App.Endpoint.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request.CancelMsgsHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Request.CancelMsgsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request.ReplayMissingHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Request.ReplayMissingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request.BulkReplayHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Request.BulkReplayHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request.RecoverHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Request.RecoverHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Request.SendExampleHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Request.SendExampleHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
