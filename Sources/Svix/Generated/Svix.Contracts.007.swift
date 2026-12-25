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

extension Svix.API.Auth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var poller: Svix.API.Auth.App.Poller { get }
            var mcpToken: Svix.API.Auth.App.McpToken { get }
            func expireAll(appId: String, _ headers: Svix.API.Auth.App.Request.ExpireAllHeaders, _ request: Svix.API.Auth.App.Request.ExpireAll) async throws(Svix.Failure)
            func createMessageToken(
                appId: String,
                _ headers: Svix.API.Auth.App.Request.CreateMessageTokenHeaders,
                _ request: Svix.API.Auth.App.Request.CreateMessageToken
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension Svix.API.Auth.App: HTTP.Interface {}

extension Svix.API.Auth.App.ExpireAll: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/app"
        \.appId
        "expire-all"
        HTTP.Header.record(Svix.API.Auth.App.Request.ExpireAllHeaders.self)
        HTTP.Body.json(Svix.API.Auth.App.Request.ExpireAll.self)
    }
}

extension Svix.API.Auth.App.CreateMessageToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/app"
        \.appId
        "create-message-token"
        HTTP.Header.record(Svix.API.Auth.App.Request.CreateMessageTokenHeaders.self)
        HTTP.Body.json(Svix.API.Auth.App.Request.CreateMessageToken.self)
    }
}

extension Svix.API.Auth.App {
    public enum Request {}
}

extension Svix.API.Auth.App.Request {
    public struct ExpireAllHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Auth.App.Request {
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

extension Svix.API.Auth.App.Request {
    public struct CreateMessageTokenHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Auth.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMessageToken: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiry: Int64?

        public init(name: String, expiry: Int64? = nil) {
            self.name = name
            self.expiry = expiry
        }
    }
}
