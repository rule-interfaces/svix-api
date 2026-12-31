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
    public struct ApiKey: ApiKey.Interface, Sendable {
        public protocol Interface {
            func expire(
                envId: String,
                keyId: String,
                _ headers: SvixContracts1.Management.Authentication.ApiKey.Request.ExpireHeaders,
                _ request: SvixContracts1.Management.Authentication.ApiKey.Request.Expire
            ) async throws(Svix.Failure)
            func get(envId: String, keyId: String) async throws(Svix.Failure) -> Svix.ApiKeyCensoredOut
            func replace(envId: String, keyId: String, _ request: SvixContracts1.Management.Authentication.ApiKey.Request.Replace) async throws(Svix.Failure) -> Svix.ApiKeyCensoredOut
            func update(envId: String, keyId: String, _ request: SvixContracts1.Management.Authentication.ApiKey.Request.Update) async throws(Svix.Failure) -> Svix.ApiKeyCensoredOut
            func get(envId: String, _ query: SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery) async throws(Svix.Failure) -> Svix.ListResponseApiKeyCensoredOut
            func create(
                envId: String,
                _ headers: SvixContracts1.Management.Authentication.ApiKey.Request.CreateHeaders,
                _ request: SvixContracts1.Management.Authentication.ApiKey.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApiKeyOut
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey: HTTP.Interface {}

extension SvixContracts1.Management.Authentication.ApiKey.Expire: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/authentication"
        \.envId
        "api-key"
        \.keyId
        "expire"
        HTTP.Header.record(SvixContracts1.Management.Authentication.ApiKey.Request.ExpireHeaders.self)
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiKey.Request.Expire.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.GetEnvIdKeyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/authentication"
        \.envId
        "api-key"
        \.keyId
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/management/authentication"
        \.envId
        "api-key"
        \.keyId
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiKey.Request.Replace.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/management/authentication"
        \.envId
        "api-key"
        \.keyId
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiKey.Request.Update.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.GetEnvIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/authentication"
        \.envId
        "api-key"
        HTTP.Query.form(SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/authentication"
        \.envId
        "api-key"
        HTTP.Header.record(SvixContracts1.Management.Authentication.ApiKey.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Management.Authentication.ApiKey.Request.Create.self)
    }
}

extension SvixContracts1.Management.Authentication.ApiKey {
    public enum Request {}
}

extension SvixContracts1.Management.Authentication.ApiKey.Request {
    public struct ExpireHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expire: Hashable, Sendable, JSON.Coded {
        public var expiry: Int32?

        public init(expiry: Int32? = nil) {
            self.expiry = expiry
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request {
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

extension SvixContracts1.Management.Authentication.ApiKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEnvIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request {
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

extension SvixContracts1.Management.Authentication.ApiKey.Request.ExpireHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request.ExpireHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.Authentication.ApiKey.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
