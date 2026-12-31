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
    public struct Poll: Poll.Interface, Sendable {
        public protocol Interface {
            var unsubscribe: SvixContracts1.App.McpEvents.Poll.Unsubscribe { get }
            func create(
                appId: String,
                _ headers: SvixContracts1.App.McpEvents.Poll.Request.CreateHeaders,
                _ request: SvixContracts1.App.McpEvents.Poll.Request.Create
            ) async throws(Svix.Failure) -> Svix.McpEventsPollOut
        }
    }
}

extension SvixContracts1.App.McpEvents.Poll: HTTP.Interface {}

extension SvixContracts1.App.McpEvents.Poll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "mcp-events/poll"
        HTTP.Header.record(SvixContracts1.App.McpEvents.Poll.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.McpEvents.Poll.Request.Create.self)
    }
}

extension SvixContracts1.App.McpEvents.Poll {
    public enum Request {}
}

extension SvixContracts1.App.McpEvents.Poll.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.McpEvents.Poll.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: JSON?
        public var cursor: String?
        @Named("maxAgeMs")
        public var maxAgeMs: UInt64?
        @Named("maxEvents")
        public var maxEvents: Int64?
        public var subscriber: String?
        @Named("ttlMs")
        public var ttlMs: UInt64?
        public var channels: [String]?

        public init(
            name: String,
            arguments: JSON? = nil,
            cursor: String? = nil,
            maxAgeMs: UInt64? = nil,
            maxEvents: Int64? = nil,
            subscriber: String? = nil,
            ttlMs: UInt64? = nil,
            channels: [String]? = nil
        ) {
            self.name = name
            self.arguments = arguments
            self.cursor = cursor
            self.maxAgeMs = maxAgeMs
            self.maxEvents = maxEvents
            self.subscriber = subscriber
            self.ttlMs = ttlMs
            self.channels = channels
        }
    }
}

extension SvixContracts1.App.McpEvents.Poll.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.McpEvents.Poll.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
