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
    public struct Autoconfig: Autoconfig.Interface, Sendable {
        public protocol Interface {
            var endpoint: Svix.API.App.Autoconfig.Endpoint { get }
            var destination: Svix.API.App.Autoconfig.Destination { get }
            func get(appId: String, _ query: Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseAutoConfigSubscriptionOut
            func create(appId: String, _ headers: Svix.API.App.Autoconfig.Request.CreateHeaders, _ request: Svix.API.App.Autoconfig.Request.Create) async throws(Svix.Failure) -> Svix.AutoConfigOut
            func get(appId: String, autoconfigId: String) async throws(Svix.Failure) -> Svix.AutoConfigSubscriptionOut
            func delete(appId: String, autoconfigId: String) async throws(Svix.Failure)
            func rotate(
                appId: String,
                autoconfigId: String,
                _ headers: Svix.API.App.Autoconfig.Request.RotateHeaders,
                _ request: Svix.API.App.Autoconfig.Request.Rotate
            ) async throws(Svix.Failure) -> Svix.AutoConfigOut
        }
    }
}

extension Svix.API.App.Autoconfig: HTTP.Interface {}

extension Svix.API.App.Autoconfig.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "autoconfig"
        HTTP.Query.form(Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery.self)
    }
}

extension Svix.API.App.Autoconfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "autoconfig"
        HTTP.Header.record(Svix.API.App.Autoconfig.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Autoconfig.Request.Create.self)
    }
}

extension Svix.API.App.Autoconfig.GetAppIdAutoconfigId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
    }
}

extension Svix.API.App.Autoconfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
    }
}

extension Svix.API.App.Autoconfig.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
        "rotate"
        HTTP.Header.record(Svix.API.App.Autoconfig.Request.RotateHeaders.self)
        HTTP.Body.json(Svix.API.App.Autoconfig.Request.Rotate.self)
    }
}

extension Svix.API.App.Autoconfig {
    public enum Request {}
}

extension Svix.API.App.Autoconfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var status: Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery.Status?
        public var endpId: String?
        public var destId: String?

        public init(status: Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery.Status? = nil, endpId: String? = nil, destId: String? = nil) {
            self.status = status
            self.endpId = endpId
            self.destId = destId
        }
    }
}

extension Svix.API.App.Autoconfig.Request {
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

extension Svix.API.App.Autoconfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(featureFlags: [String]? = nil) {
            self.featureFlags = featureFlags
        }
    }
}

extension Svix.API.App.Autoconfig.Request {
    public struct RotateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Autoconfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rotate: Hashable, Sendable, JSON.Coded {
        @Named("signingSecret")
        public var signingSecret: Svix.EndpointSecretRotateIn?

        public init(signingSecret: Svix.EndpointSecretRotateIn? = nil) {
            self.signingSecret = signingSecret
        }
    }
}

extension Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case pending
        case active
    }
}
