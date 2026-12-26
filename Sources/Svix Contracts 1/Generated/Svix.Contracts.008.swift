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

extension SvixContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var poller: SvixContracts1.Auth.App.Poller { get }
            var mcpToken: SvixContracts1.Auth.App.McpToken { get }
            func expireAll(appId: String, _ headers: SvixContracts1.Auth.App.Request.ExpireAllHeaders, _ request: SvixContracts1.Auth.App.Request.ExpireAll) async throws(Svix.Failure)
            func createMessageToken(
                appId: String,
                _ headers: SvixContracts1.Auth.App.Request.CreateMessageTokenHeaders,
                _ request: SvixContracts1.Auth.App.Request.CreateMessageToken
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension SvixContracts1.Auth.App: HTTP.Interface {}

extension SvixContracts1.Auth.App.ExpireAll: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/app"
        \.appId
        "expire-all"
        HTTP.Header.record(SvixContracts1.Auth.App.Request.ExpireAllHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.App.Request.ExpireAll.self)
    }
}

extension SvixContracts1.Auth.App.CreateMessageToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/app"
        \.appId
        "create-message-token"
        HTTP.Header.record(SvixContracts1.Auth.App.Request.CreateMessageTokenHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.App.Request.CreateMessageToken.self)
    }
}

extension SvixContracts1.Auth.App {
    public enum Request {}
}

extension SvixContracts1.Auth.App.Request {
    public struct ExpireAllHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpireAll: Hashable, Sendable, JSON.Coded {
        public var expiry: Int64?
        @Named("sessionIds")
        public var sessionIds: [String]?

        public init(expiry: Int64? = nil, sessionIds: [String]? = nil) {
            self.expiry = expiry
            self.sessionIds = sessionIds
        }
    }
}

extension SvixContracts1.Auth.App.Request {
    public struct CreateMessageTokenHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMessageToken: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiry: UInt64?

        public init(name: String, expiry: UInt64? = nil) {
            self.name = name
            self.expiry = expiry
        }
    }
}

extension SvixContracts1.Auth.App.Request.ExpireAllHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.App.Request.ExpireAllHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.App.Request.CreateMessageTokenHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.App.Request.CreateMessageTokenHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
