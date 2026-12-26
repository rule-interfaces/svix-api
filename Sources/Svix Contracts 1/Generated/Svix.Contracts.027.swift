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

extension SvixContracts1.Management.Authentication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiToken: ApiToken.Interface, Sendable {
        public protocol Interface {
            func expire(
                envId: String,
                keyId: String,
                _ headers: SvixContracts1.Management.Authentication.ApiToken.Request.ExpireHeaders,
                _ request: SvixContracts1.Management.Authentication.ApiToken.Request.Expire
            ) async throws(Svix.Failure)
            func get(envId: String, keyId: String) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut
            func replace(envId: String, keyId: String, _ request: SvixContracts1.Management.Authentication.ApiToken.Request.Replace) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut
            func update(envId: String, keyId: String, _ request: SvixContracts1.Management.Authentication.ApiToken.Request.Update) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut
            func get(envId: String, _ query: SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery) async throws(Svix.Failure) -> Svix.ListResponseApiTokenCensoredOut
            func create(
                envId: String,
                _ headers: SvixContracts1.Management.Authentication.ApiToken.Request.CreateHeaders,
                _ request: SvixContracts1.Management.Authentication.ApiToken.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken: HTTP.Interface {}

extension SvixContracts1.Management.Authentication.ApiToken.Expire: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
        "expire"
        HTTP.Header.record(SvixContracts1.Management.Authentication.ApiToken.Request.ExpireHeaders.self)
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiToken.Request.Expire.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.GetEnvIdKeyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiToken.Request.Replace.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiToken.Request.Update.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.GetEnvIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/authentication"
        \.envId
        "api-token"
        HTTP.Query.form(SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/authentication"
        \.envId
        "api-token"
        HTTP.Header.record(SvixContracts1.Management.Authentication.ApiToken.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiToken.Request.Create.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiToken {
    public enum Request {}
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    public struct ExpireHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expire: Hashable, Sendable, JSON.Coded {
        public var expiry: Int32?

        public init(expiry: Int32? = nil) {
            self.expiry = expiry
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scopes: [String]?

        public init(name: String? = nil, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEnvIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var scopes: [String]?

        public init(name: String, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request.ExpireHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request.ExpireHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.Authentication.ApiToken.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
