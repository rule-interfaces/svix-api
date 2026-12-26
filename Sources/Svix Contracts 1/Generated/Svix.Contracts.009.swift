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
    public struct OrgGroupAdminToken: OrgGroupAdminToken.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseGlobalApiTokenCensoredOut
            func create(
                _ headers: SvixContracts1.Auth.OrgGroupAdminToken.Request.CreateHeaders,
                _ request: SvixContracts1.Auth.OrgGroupAdminToken.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut
            func replace(keyId: String, _ request: SvixContracts1.Auth.OrgGroupAdminToken.Request.Replace) async throws(Svix.Failure) -> Svix.GlobalApiTokenCensoredOut
            func expire(
                keyId: String,
                _ headers: SvixContracts1.Auth.OrgGroupAdminToken.Request.ExpireHeaders,
                _ request: SvixContracts1.Auth.OrgGroupAdminToken.Request.Expire
            ) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken: HTTP.Interface {}

extension SvixContracts1.Auth.OrgGroupAdminToken.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/org-group-admin-token"
        HTTP.Query.form(SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery.self)
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/org-group-admin-token"
        HTTP.Header.record(SvixContracts1.Auth.OrgGroupAdminToken.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.OrgGroupAdminToken.Request.Create.self)
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/auth/org-group-admin-token"
        \.keyId
        HTTP.Body.json(SvixContracts1.Auth.OrgGroupAdminToken.Request.Replace.self)
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Expire: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/org-group-admin-token"
        \.keyId
        "expire"
        HTTP.Header.record(SvixContracts1.Auth.OrgGroupAdminToken.Request.ExpireHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.OrgGroupAdminToken.Request.Expire.self)
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken {
    public enum Request {}
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiry: UInt64?

        public init(name: String, expiry: UInt64? = nil) {
            self.name = name
            self.expiry = expiry
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request {
    public struct ExpireHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expire: Hashable, Sendable, JSON.Coded {
        public var expiry: Int32?

        public init(expiry: Int32? = nil) {
            self.expiry = expiry
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request.ExpireHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.OrgGroupAdminToken.Request.ExpireHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
