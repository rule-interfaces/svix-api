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

extension SvixContracts1.App.McpEvents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unsubscribe: Unsubscribe.Interface, Sendable {
        public protocol Interface {
            func create(
                appId: String,
                _ headers: SvixContracts1.App.McpEvents.Unsubscribe.Request.CreateHeaders,
                _ request: SvixContracts1.App.McpEvents.Unsubscribe.Request.Create
            ) async throws(Svix.Failure) -> Svix.McpEventsUnsubscribeOut
        }
    }
}

extension SvixContracts1.App.McpEvents.Unsubscribe: HTTP.Interface {}

extension SvixContracts1.App.McpEvents.Unsubscribe.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "mcp-events/unsubscribe"
        HTTP.Header.record(SvixContracts1.App.McpEvents.Unsubscribe.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.McpEvents.Unsubscribe.Request.Create.self)
    }
}

extension SvixContracts1.App.McpEvents.Unsubscribe {
    public enum Request {}
}

extension SvixContracts1.App.McpEvents.Unsubscribe.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.McpEvents.Unsubscribe.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var delivery: Svix.McpEventsUnsubscribeDeliveryIn
        public var arguments: JSON?
        public var terminate: Svix.McpEventsErrorIn?

        public init(name: String, delivery: Svix.McpEventsUnsubscribeDeliveryIn, arguments: JSON? = nil, terminate: Svix.McpEventsErrorIn? = nil) {
            self.name = name
            self.delivery = delivery
            self.arguments = arguments
            self.terminate = terminate
        }
    }
}

extension SvixContracts1.App.McpEvents.Unsubscribe.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.McpEvents.Unsubscribe.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
