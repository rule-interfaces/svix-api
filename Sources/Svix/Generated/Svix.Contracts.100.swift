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

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var alertEmail: Svix.API.App.AlertEmail { get }
            var settingsInternal: Svix.API.App.SettingsInternal { get }
            var stats: Svix.API.App.Stats { get }
            var endpoint: Svix.API.App.Endpoint { get }
            var mcpEvents: Svix.API.App.McpEvents { get }
            var msg: Svix.API.App.Msg { get }
            var events: Svix.API.App.Events { get }
            var attempt: Svix.API.App.Attempt { get }
            var integration: Svix.API.App.Integration { get }
            var autoconfig: Svix.API.App.Autoconfig { get }
            var destination: Svix.API.App.Destination { get }
            var poller: Svix.API.App.Poller { get }
            var pollingEndpoint: Svix.API.App.PollingEndpoint { get }
            var inbound: Svix.API.App.Inbound { get }
            func get(_ query: Svix.API.App.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseApplicationOut
            func create(
                _ query: Svix.API.App.Request.CreateQuery,
                _ headers: Svix.API.App.Request.CreateHeaders,
                _ request: Svix.API.App.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApplicationOut
            func get(appId: String) async throws(Svix.Failure) -> Svix.ApplicationOut
            func replace(appId: String, _ request: Svix.API.App.Request.Replace) async throws(Svix.Failure) -> Svix.ApplicationOut
            func update(appId: String, _ request: Svix.API.App.Request.Update) async throws(Svix.Failure) -> Svix.ApplicationOut
            func delete(appId: String) async throws(Svix.Failure)
            func autoConfig(appId: String, _ headers: Svix.API.App.Request.AutoConfigHeaders) async throws(Svix.Failure) -> Svix.AutoConfigV1Out
        }
    }
}

extension Svix.API.App: HTTP.Interface {}

extension Svix.API.App.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        HTTP.Query.form(Svix.API.App.Request.GetQueryQuery.self)
    }
}

extension Svix.API.App.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        HTTP.Query.form(Svix.API.App.Request.CreateQuery.self)
        HTTP.Header.record(Svix.API.App.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Request.Create.self)
    }
}

extension Svix.API.App.GetAppId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
    }
}

extension Svix.API.App.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        HTTP.Body.json(Svix.API.App.Request.Replace.self)
    }
}

extension Svix.API.App.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        HTTP.Body.json(Svix.API.App.Request.Update.self)
    }
}

extension Svix.API.App.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
    }
}

extension Svix.API.App.AutoConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "auto-config"
        HTTP.Header.record(Svix.API.App.Request.AutoConfigHeaders.self)
    }
}

extension Svix.API.App {
    public enum Request {}
}

extension Svix.API.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var excludeAppsWithNoEndpoints: Bool?
        public var excludeAppsWithDisabledEndpoints: Bool?
        public var excludeAppsWithSvixPlayEndpoints: Bool?
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.App.Request.GetQueryQuery.Order?

        public init(
            excludeAppsWithNoEndpoints: Bool? = nil,
            excludeAppsWithDisabledEndpoints: Bool? = nil,
            excludeAppsWithSvixPlayEndpoints: Bool? = nil,
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.App.Request.GetQueryQuery.Order? = nil
        ) {
            self.excludeAppsWithNoEndpoints = excludeAppsWithNoEndpoints
            self.excludeAppsWithDisabledEndpoints = excludeAppsWithDisabledEndpoints
            self.excludeAppsWithSvixPlayEndpoints = excludeAppsWithSvixPlayEndpoints
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var getIfExists: Bool?

        public init(getIfExists: Bool? = nil) {
            self.getIfExists = getIfExists
        }
    }
}

extension Svix.API.App.Request {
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

extension Svix.API.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.throttleRate = throttleRate
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.throttleRate = throttleRate
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.throttleRate = throttleRate
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Request {
    public struct AutoConfigHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
