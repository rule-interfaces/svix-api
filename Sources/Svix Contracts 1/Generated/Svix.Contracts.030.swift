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

extension SvixContracts1.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environment: Environment.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts1.Management.Environment.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseEnvironmentModelOut
            func create(
                _ headers: SvixContracts1.Management.Environment.Request.CreateHeaders,
                _ request: SvixContracts1.Management.Environment.Request.Create
            ) async throws(Svix.Failure) -> Svix.EnvironmentModelOut
            func get(envId: String) async throws(Svix.Failure) -> Svix.EnvironmentModelOut
            func replace(envId: String, _ request: SvixContracts1.Management.Environment.Request.Replace) async throws(Svix.Failure) -> Svix.EnvironmentModelOut
            func delete(envId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.Management.Environment: HTTP.Interface {}

extension SvixContracts1.Management.Environment.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/environment"
        HTTP.Query.form(SvixContracts1.Management.Environment.Request.GetQuery.self)
    }
}

extension SvixContracts1.Management.Environment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/environment"
        HTTP.Header.record(SvixContracts1.Management.Environment.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Management.Environment.Request.Create.self)
    }
}

extension SvixContracts1.Management.Environment.GetEnvId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/environment"
        \.envId
    }
}

extension SvixContracts1.Management.Environment.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/management/environment"
        \.envId
        HTTP.Body.json(SvixContracts1.Management.Environment.Request.Replace.self)
    }
}

extension SvixContracts1.Management.Environment.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/management/environment"
        \.envId
    }
}

extension SvixContracts1.Management.Environment {
    public enum Request {}
}

extension SvixContracts1.Management.Environment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.Management.Environment.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Management.Environment.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.Management.Environment.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Environment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: SvixContracts1.Management.Environment.Request.Create.TypeValue

        public init(name: String, type: SvixContracts1.Management.Environment.Request.Create.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension SvixContracts1.Management.Environment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension SvixContracts1.Management.Environment.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.Management.Environment.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.Management.Environment.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.Environment.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.Environment.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.Management.Environment.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case production
        case other(String)
    }
}
