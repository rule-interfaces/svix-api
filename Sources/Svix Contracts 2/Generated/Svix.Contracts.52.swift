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

extension SvixContracts2.Connector.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discord: Discord.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: SvixContracts2.Connector.Oauth.Discord.Request.CreateHeaders,
                _ request: SvixContracts2.Connector.Oauth.Discord.Request.Create
            ) async throws(Svix.Failure) -> Svix.IncomingWebhookPayloadOut
        }
    }
}

extension SvixContracts2.Connector.Oauth.Discord: HTTP.Interface {}

extension SvixContracts2.Connector.Oauth.Discord.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/connector/oauth/discord"
        HTTP.Header.record(SvixContracts2.Connector.Oauth.Discord.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Connector.Oauth.Discord.Request.Create.self)
    }
}

extension SvixContracts2.Connector.Oauth.Discord {
    public enum Request {}
}

extension SvixContracts2.Connector.Oauth.Discord.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Connector.Oauth.Discord.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        @Named("redirectUri")
        public var redirectUri: String

        public init(code: String, redirectUri: String) {
            self.code = code
            self.redirectUri = redirectUri
        }
    }
}

extension SvixContracts2.Connector.Oauth.Discord.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Connector.Oauth.Discord.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
