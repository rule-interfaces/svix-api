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
public import Svix_Types

extension SvixContracts2.Msg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Broadcast: Broadcast.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: SvixContracts2.Msg.Broadcast.Request.CreateHeaders, _ request: SvixContracts2.Msg.Broadcast.Request.Create) async throws(Svix.Failure) -> Svix.MessageBroadcastOut
        }
    }
}

extension SvixContracts2.Msg.Broadcast: HTTP.Interface {}

extension SvixContracts2.Msg.Broadcast.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/msg/broadcast"
        HTTP.Header.record(SvixContracts2.Msg.Broadcast.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Msg.Broadcast.Request.Create.self)
    }
}

extension SvixContracts2.Msg.Broadcast {
    public enum Request {}
}

extension SvixContracts2.Msg.Broadcast.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Msg.Broadcast.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        @Named("appIds")
        public var appIds: [String]?
        @Named("payloadRetentionPeriod")
        public var payloadRetentionPeriod: Int64?
        @Named("payloadRetentionHours")
        public var payloadRetentionHours: Int64?

        public init(
            eventType: String,
            payload: JSON,
            eventId: String? = nil,
            channels: [String]? = nil,
            appIds: [String]? = nil,
            payloadRetentionPeriod: Int64? = nil,
            payloadRetentionHours: Int64? = nil
        ) {
            self.eventType = eventType
            self.payload = payload
            self.eventId = eventId
            self.channels = channels
            self.appIds = appIds
            self.payloadRetentionPeriod = payloadRetentionPeriod
            self.payloadRetentionHours = payloadRetentionHours
        }
    }
}

extension SvixContracts2.Msg.Broadcast.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Msg.Broadcast.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
