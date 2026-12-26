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

extension SvixContracts1.Auth.Dashboard.McpOauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consent: Consent.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders,
                _ request: SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.Create
            ) async throws(Svix.Failure) -> Svix.McpOAuthConsentOut
        }
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent: HTTP.Interface {}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/dashboard/mcp-oauth/consent"
        HTTP.Header.record(SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.Create.self)
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent {
    public enum Request {}
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("redirectUri")
        public var redirectUri: String
        @Named("codeChallenge")
        public var codeChallenge: String
        @Named("codeChallengeMethod")
        public var codeChallengeMethod: String
        public var state: String?
        public var resource: String?

        public init(clientId: String, redirectUri: String, codeChallenge: String, codeChallengeMethod: String, state: String? = nil, resource: String? = nil) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.state = state
            self.resource = resource
        }
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
