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
    public struct Environment: Environment.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.Management.Environment.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseEnvironmentModelOut
            func create(
                _ headers: Svix.API.Management.Environment.Request.CreateHeaders,
                _ request: Svix.API.Management.Environment.Request.Create
            ) async throws(Svix.Failure) -> Svix.EnvironmentModelOut
            func get(envId: String) async throws(Svix.Failure) -> Svix.EnvironmentModelOut
            func replace(envId: String, _ request: Svix.API.Management.Environment.Request.Replace) async throws(Svix.Failure) -> Svix.EnvironmentModelOut
            func delete(envId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Management.Environment: HTTP.Interface {}

extension Svix.API.Management.Environment.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/environment"
        HTTP.Query.form(Svix.API.Management.Environment.Request.GetQueryQuery.self)
    }
}

extension Svix.API.Management.Environment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/environment"
        HTTP.Header.record(Svix.API.Management.Environment.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Management.Environment.Request.Create.self)
    }
}

extension Svix.API.Management.Environment.GetEnvId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/environment"
        \.envId
    }
}

extension Svix.API.Management.Environment.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/management/environment"
        \.envId
        HTTP.Body.json(Svix.API.Management.Environment.Request.Replace.self)
    }
}

extension Svix.API.Management.Environment.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/management/environment"
        \.envId
    }
}

extension Svix.API.Management.Environment {
    public enum Request {}
}

extension Svix.API.Management.Environment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Management.Environment.Request.GetQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Management.Environment.Request.GetQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Management.Environment.Request {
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

extension Svix.API.Management.Environment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Svix.API.Management.Environment.Request.Create.TypeValue

        public init(name: String, type: Svix.API.Management.Environment.Request.Create.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Svix.API.Management.Environment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Svix.API.Management.Environment.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}

extension Svix.API.Management.Environment.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case development
        case production
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "development": .development
                case "production": .production
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .development: "development"
            case .production: "production"
            case .other(let value): value
            }
        }
    }
}
