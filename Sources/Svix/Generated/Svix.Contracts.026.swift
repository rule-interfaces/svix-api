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

extension Svix.API.Management {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomDomain: CustomDomain.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.Management.CustomDomain.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseCustomDomainOut
            func create(
                _ headers: Svix.API.Management.CustomDomain.Request.CreateHeaders,
                _ request: Svix.API.Management.CustomDomain.Request.Create
            ) async throws(Svix.Failure) -> Svix.CustomDomainOut
            func get(customDomainId: String) async throws(Svix.Failure) -> Svix.CustomDomainOut
            func delete(customDomainId: String) async throws(Svix.Failure)
            func disable(customDomainId: String, _ headers: Svix.API.Management.CustomDomain.Request.DisableHeaders) async throws(Svix.Failure) -> Svix.CustomDomainOut
            func enable(customDomainId: String, _ headers: Svix.API.Management.CustomDomain.Request.EnableHeaders) async throws(Svix.Failure) -> Svix.CustomDomainOut
        }
    }
}

extension Svix.API.Management.CustomDomain: HTTP.Interface {}

extension Svix.API.Management.CustomDomain.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/custom-domain"
        HTTP.Query.form(Svix.API.Management.CustomDomain.Request.GetQueryQuery.self)
    }
}

extension Svix.API.Management.CustomDomain.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/custom-domain"
        HTTP.Header.record(Svix.API.Management.CustomDomain.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Management.CustomDomain.Request.Create.self)
    }
}

extension Svix.API.Management.CustomDomain.GetCustomDomainId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/custom-domain"
        \.customDomainId
    }
}

extension Svix.API.Management.CustomDomain.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/management/custom-domain"
        \.customDomainId
    }
}

extension Svix.API.Management.CustomDomain.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/custom-domain"
        \.customDomainId
        "disable"
        HTTP.Header.record(Svix.API.Management.CustomDomain.Request.DisableHeaders.self)
    }
}

extension Svix.API.Management.CustomDomain.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/custom-domain"
        \.customDomainId
        "enable"
        HTTP.Header.record(Svix.API.Management.CustomDomain.Request.EnableHeaders.self)
    }
}

extension Svix.API.Management.CustomDomain {
    public enum Request {}
}

extension Svix.API.Management.CustomDomain.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Management.CustomDomain.Request.GetQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Management.CustomDomain.Request.GetQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Management.CustomDomain.Request {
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

extension Svix.API.Management.CustomDomain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}

extension Svix.API.Management.CustomDomain.Request {
    public struct DisableHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Management.CustomDomain.Request {
    public struct EnableHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Management.CustomDomain.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
