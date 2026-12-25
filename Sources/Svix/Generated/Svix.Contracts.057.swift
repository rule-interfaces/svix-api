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

extension Svix.API.App.McpEvents {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscribe: Subscribe.Interface, Sendable {
        public protocol Interface {
            func create(
                appId: String,
                _ headers: Svix.API.App.McpEvents.Subscribe.Request.CreateHeaders,
                _ request: Svix.API.App.McpEvents.Subscribe.Request.Create
            ) async throws(Svix.Failure) -> Svix.McpEventsSubscribeOut
        }
    }
}

extension Svix.API.App.McpEvents.Subscribe: HTTP.Interface {}

extension Svix.API.App.McpEvents.Subscribe.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "mcp-events/subscribe"
        HTTP.Header.record(Svix.API.App.McpEvents.Subscribe.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.McpEvents.Subscribe.Request.Create.self)
    }
}

extension Svix.API.App.McpEvents.Subscribe {
    public enum Request {}
}

extension Svix.API.App.McpEvents.Subscribe.Request {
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

extension Svix.API.App.McpEvents.Subscribe.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var delivery: Svix.McpEventsSubscribeDeliveryIn
        public var arguments: JSON?
        @Named("ttlMs")
        public var ttlMs: Int64?
        @Named("secretGracePeriodSeconds")
        public var secretGracePeriodSeconds: Int64?
        @Named("challengeMode")
        public var challengeMode: Svix.API.App.McpEvents.Subscribe.Request.Create.ChallengeMode?
        public var channels: [String]?

        public init(
            name: String,
            delivery: Svix.McpEventsSubscribeDeliveryIn,
            arguments: JSON? = nil,
            ttlMs: Int64? = nil,
            secretGracePeriodSeconds: Int64? = nil,
            challengeMode: Svix.API.App.McpEvents.Subscribe.Request.Create.ChallengeMode? = nil,
            channels: [String]? = nil
        ) {
            self.name = name
            self.delivery = delivery
            self.arguments = arguments
            self.ttlMs = ttlMs
            self.secretGracePeriodSeconds = secretGracePeriodSeconds
            self.challengeMode = challengeMode
            self.channels = channels
        }
    }
}

extension Svix.API.App.McpEvents.Subscribe.Request.Create {
    public enum ChallengeMode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case challengeResponse
        case echo
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "challenge-response": .challengeResponse
                case "echo": .echo
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .challengeResponse: "challenge-response"
            case .echo: "echo"
            case .other(let value): value
            }
        }
    }
}
