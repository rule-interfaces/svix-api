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

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var key: Svix.API.App.Integration.Key { get }
            func get(appId: String, _ query: Svix.API.App.Integration.Request.GetAppIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseIntegrationOut
            func create(appId: String, _ headers: Svix.API.App.Integration.Request.CreateHeaders, _ request: Svix.API.App.Integration.Request.Create) async throws(Svix.Failure) -> Svix.IntegrationOut
            func get(appId: String, integId: String) async throws(Svix.Failure) -> Svix.IntegrationOut
            func replace(appId: String, integId: String, _ request: Svix.API.App.Integration.Request.Replace) async throws(Svix.Failure) -> Svix.IntegrationOut
            func delete(appId: String, integId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.Integration: HTTP.Interface {}

extension Svix.API.App.Integration.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "integration"
        HTTP.Query.form(Svix.API.App.Integration.Request.GetAppIdQueryQuery.self)
    }
}

extension Svix.API.App.Integration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "integration"
        HTTP.Header.record(Svix.API.App.Integration.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Integration.Request.Create.self)
    }
}

extension Svix.API.App.Integration.GetAppIdIntegId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "integration"
        \.integId
    }
}

extension Svix.API.App.Integration.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "integration"
        \.integId
        HTTP.Body.json(Svix.API.App.Integration.Request.Replace.self)
    }
}

extension Svix.API.App.Integration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "integration"
        \.integId
    }
}

extension Svix.API.App.Integration {
    public enum Request {}
}

extension Svix.API.App.Integration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.App.Integration.Request.GetAppIdQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.App.Integration.Request.GetAppIdQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.App.Integration.Request {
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

extension Svix.API.App.Integration.Request {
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

extension Svix.API.App.Integration.Request {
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

extension Svix.API.App.Integration.Request.GetAppIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
