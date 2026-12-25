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

extension Svix.API.Management.Authentication {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiToken: ApiToken.Interface, Sendable {
        public protocol Interface {
            func expire(
                envId: String,
                keyId: String,
                _ headers: Svix.API.Management.Authentication.ApiToken.Request.ExpireHeaders,
                _ request: Svix.API.Management.Authentication.ApiToken.Request.Expire
            ) async throws(Svix.Failure)
            func get(envId: String, keyId: String) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut
            func replace(envId: String, keyId: String, _ request: Svix.API.Management.Authentication.ApiToken.Request.Replace) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut
            func update(envId: String, keyId: String, _ request: Svix.API.Management.Authentication.ApiToken.Request.Update) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut
            func get(envId: String, _ query: Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseApiTokenCensoredOut
            func create(
                envId: String,
                _ headers: Svix.API.Management.Authentication.ApiToken.Request.CreateHeaders,
                _ request: Svix.API.Management.Authentication.ApiToken.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension Svix.API.Management.Authentication.ApiToken: HTTP.Interface {}

extension Svix.API.Management.Authentication.ApiToken.Expire: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
        "expire"
        HTTP.Header.record(Svix.API.Management.Authentication.ApiToken.Request.ExpireHeaders.self)
        HTTP.Body.json(Svix.API.Management.Authentication.ApiToken.Request.Expire.self)
    }
}

extension Svix.API.Management.Authentication.ApiToken.GetEnvIdKeyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
    }
}

extension Svix.API.Management.Authentication.ApiToken.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
        HTTP.Body.json(Svix.API.Management.Authentication.ApiToken.Request.Replace.self)
    }
}

extension Svix.API.Management.Authentication.ApiToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/management/authentication"
        \.envId
        "api-token"
        \.keyId
        HTTP.Body.json(Svix.API.Management.Authentication.ApiToken.Request.Update.self)
    }
}

extension Svix.API.Management.Authentication.ApiToken.GetEnvIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/authentication"
        \.envId
        "api-token"
        HTTP.Query.form(Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery.self)
    }
}

extension Svix.API.Management.Authentication.ApiToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/authentication"
        \.envId
        "api-token"
        HTTP.Header.record(Svix.API.Management.Authentication.ApiToken.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Management.Authentication.ApiToken.Request.Create.self)
    }
}

extension Svix.API.Management.Authentication.ApiToken {
    public enum Request {}
}

extension Svix.API.Management.Authentication.ApiToken.Request {
    public struct ExpireHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Management.Authentication.ApiToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expire: Hashable, Sendable, JSON.Coded {
        public var expiry: Int64?

        public init(expiry: Int64? = nil) {
            self.expiry = expiry
        }
    }
}

extension Svix.API.Management.Authentication.ApiToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Svix.API.Management.Authentication.ApiToken.Request {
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

extension Svix.API.Management.Authentication.ApiToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEnvIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Management.Authentication.ApiToken.Request {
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

extension Svix.API.Management.Authentication.ApiToken.Request {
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

extension Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
