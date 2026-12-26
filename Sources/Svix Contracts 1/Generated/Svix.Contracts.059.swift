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

extension SvixContracts1.App.Endpoint.Msg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestAttempt: TestAttempt.Interface, Sendable {
        public protocol Interface {
            func create(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders,
                _ request: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create
            ) async throws(Svix.Failure) -> Svix.MessageAttemptOut
        }
    }
}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "msg/test-attempt"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create.self)
    }
}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt.Request {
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
        public var transformationsParams: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create.TransformationsParams?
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
            transformationsParams: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create.TransformationsParams? = nil,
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

extension SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create {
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
