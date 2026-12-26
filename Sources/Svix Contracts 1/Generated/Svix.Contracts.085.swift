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

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var key: SvixContracts1.App.Integration.Key { get }
            func get(appId: String, _ query: SvixContracts1.App.Integration.Request.GetAppIdQuery) async throws(Svix.Failure) -> Svix.ListResponseIntegrationOut
            func create(
                appId: String,
                _ headers: SvixContracts1.App.Integration.Request.CreateHeaders,
                _ request: SvixContracts1.App.Integration.Request.Create
            ) async throws(Svix.Failure) -> Svix.IntegrationOut
            func get(appId: String, integId: String) async throws(Svix.Failure) -> Svix.IntegrationOut
            func replace(appId: String, integId: String, _ request: SvixContracts1.App.Integration.Request.Replace) async throws(Svix.Failure) -> Svix.IntegrationOut
            func delete(appId: String, integId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.Integration: HTTP.Interface {}

extension SvixContracts1.App.Integration.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "integration"
        HTTP.Query.form(SvixContracts1.App.Integration.Request.GetAppIdQuery.self)
    }
}

extension SvixContracts1.App.Integration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "integration"
        HTTP.Header.record(SvixContracts1.App.Integration.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Integration.Request.Create.self)
    }
}

extension SvixContracts1.App.Integration.GetAppIdIntegId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "integration"
        \.integId
    }
}

extension SvixContracts1.App.Integration.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "integration"
        \.integId
        HTTP.Body.json(SvixContracts1.App.Integration.Request.Replace.self)
    }
}

extension SvixContracts1.App.Integration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "integration"
        \.integId
    }
}

extension SvixContracts1.App.Integration {
    public enum Request {}
}

extension SvixContracts1.App.Integration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.App.Integration.Request.GetAppIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.App.Integration.Request.GetAppIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.App.Integration.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Integration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(name: String, featureFlags: [String]? = nil) {
            self.name = name
            self.featureFlags = featureFlags
        }
    }
}

extension SvixContracts1.App.Integration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(name: String, featureFlags: [String]? = nil) {
            self.name = name
            self.featureFlags = featureFlags
        }
    }
}

extension SvixContracts1.App.Integration.Request.GetAppIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.App.Integration.Request.GetAppIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.App.Integration.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Integration.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
