import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var alertEmail: SvixContracts1.App.AlertEmail { get }
            var settingsInternal: SvixContracts1.App.SettingsInternal { get }
            var stats: SvixContracts1.App.Stats { get }
            var endpoint: SvixContracts1.App.Endpoint { get }
            var mcpEvents: SvixContracts1.App.McpEvents { get }
            var msg: SvixContracts1.App.Msg { get }
            var events: SvixContracts1.App.Events { get }
            var attempt: SvixContracts1.App.Attempt { get }
            var integration: SvixContracts1.App.Integration { get }
            var autoconfig: SvixContracts1.App.Autoconfig { get }
            var destination: SvixContracts1.App.Destination { get }
            var poller: SvixContracts1.App.Poller { get }
            var pollingEndpoint: SvixContracts1.App.PollingEndpoint { get }
            var inbound: SvixContracts1.App.Inbound { get }
            func get(_ query: SvixContracts1.App.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseApplicationOut
            func create(
                _ query: SvixContracts1.App.Request.CreateQuery,
                _ headers: SvixContracts1.App.Request.CreateHeaders,
                _ request: SvixContracts1.App.Request.Create
            ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ApplicationOut>
            func get(appId: String) async throws(Svix.Failure) -> Svix.ApplicationOut
            func replace(appId: String, _ request: SvixContracts1.App.Request.Replace) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ApplicationOut>
            func update(appId: String, _ request: SvixContracts1.App.Request.Update) async throws(Svix.Failure) -> Svix.ApplicationOut
            func delete(appId: String) async throws(Svix.Failure)
            func autoConfig(appId: String, _ headers: SvixContracts1.App.Request.AutoConfigHeaders) async throws(Svix.Failure) -> Svix.AutoConfigV1Out
        }
    }
}

extension SvixContracts1.App: HTTP.Interface {}

extension SvixContracts1.App.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        HTTP.Query.form(SvixContracts1.App.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        HTTP.Query.form(SvixContracts1.App.Request.CreateQuery.self)
        HTTP.Header.record(SvixContracts1.App.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.ApplicationOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.ApplicationOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts1.App.GetAppId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
    }
}

extension SvixContracts1.App.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        HTTP.Body.json(SvixContracts1.App.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.ApplicationOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.ApplicationOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts1.App.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        HTTP.Body.json(SvixContracts1.App.Request.Update.self)
    }
}

extension SvixContracts1.App.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
    }
}

extension SvixContracts1.App.AutoConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "auto-config"
        HTTP.Header.record(SvixContracts1.App.Request.AutoConfigHeaders.self)
    }
}

extension SvixContracts1.App {
    public enum Request {}
}

extension SvixContracts1.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludeAppsWithNoEndpoints: Bool?
        public var excludeAppsWithDisabledEndpoints: Bool?
        public var excludeAppsWithSvixPlayEndpoints: Bool?
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.App.Request.GetQuery.Order?

        public init(
            excludeAppsWithNoEndpoints: Bool? = nil,
            excludeAppsWithDisabledEndpoints: Bool? = nil,
            excludeAppsWithSvixPlayEndpoints: Bool? = nil,
            limit: UInt64? = nil,
            iterator: String? = nil,
            order: SvixContracts1.App.Request.GetQuery.Order? = nil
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

extension SvixContracts1.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var getIfExists: Bool?

        public init(getIfExists: Bool? = nil) {
            self.getIfExists = getIfExists
        }
    }
}

extension SvixContracts1.App.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Request {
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

extension SvixContracts1.App.Request {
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

extension SvixContracts1.App.Request {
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

extension SvixContracts1.App.Request {
    public struct AutoConfigHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.App.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.App.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Request.AutoConfigHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Request.AutoConfigHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
