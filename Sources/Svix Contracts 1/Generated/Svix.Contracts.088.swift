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
    public struct Autoconfig: Autoconfig.Interface, Sendable {
        public protocol Interface {
            var endpoint: SvixContracts1.App.Autoconfig.Endpoint { get }
            var destination: SvixContracts1.App.Autoconfig.Destination { get }
            func get(appId: String, _ query: SvixContracts1.App.Autoconfig.Request.GetAppIdQuery) async throws(Svix.Failure) -> Svix.ListResponseAutoConfigSubscriptionOut
            func create(
                appId: String,
                _ headers: SvixContracts1.App.Autoconfig.Request.CreateHeaders,
                _ request: SvixContracts1.App.Autoconfig.Request.Create
            ) async throws(Svix.Failure) -> Svix.AutoConfigOut
            func get(appId: String, autoconfigId: String) async throws(Svix.Failure) -> Svix.AutoConfigSubscriptionOut
            func delete(appId: String, autoconfigId: String) async throws(Svix.Failure)
            func rotate(
                appId: String,
                autoconfigId: String,
                _ headers: SvixContracts1.App.Autoconfig.Request.RotateHeaders,
                _ request: SvixContracts1.App.Autoconfig.Request.Rotate
            ) async throws(Svix.Failure) -> Svix.AutoConfigOut
        }
    }
}

extension SvixContracts1.App.Autoconfig: HTTP.Interface {}

extension SvixContracts1.App.Autoconfig.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "autoconfig"
        HTTP.Query.form(SvixContracts1.App.Autoconfig.Request.GetAppIdQuery.self)
    }
}

extension SvixContracts1.App.Autoconfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "autoconfig"
        HTTP.Header.record(SvixContracts1.App.Autoconfig.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Autoconfig.Request.Create.self)
    }
}

extension SvixContracts1.App.Autoconfig.GetAppIdAutoconfigId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
    }
}

extension SvixContracts1.App.Autoconfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
    }
}

extension SvixContracts1.App.Autoconfig.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
        "rotate"
        HTTP.Header.record(SvixContracts1.App.Autoconfig.Request.RotateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Autoconfig.Request.Rotate.self)
    }
}

extension SvixContracts1.App.Autoconfig {
    public enum Request {}
}

extension SvixContracts1.App.Autoconfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var status: SvixContracts1.App.Autoconfig.Request.GetAppIdQuery.Status?
        public var endpId: String?
        public var destId: String?

        public init(status: SvixContracts1.App.Autoconfig.Request.GetAppIdQuery.Status? = nil, endpId: String? = nil, destId: String? = nil) {
            self.status = status
            self.endpId = endpId
            self.destId = destId
        }
    }
}

extension SvixContracts1.App.Autoconfig.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Autoconfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(featureFlags: [String]? = nil) {
            self.featureFlags = featureFlags
        }
    }
}

extension SvixContracts1.App.Autoconfig.Request {
    public struct RotateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Autoconfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rotate: Hashable, Sendable, JSON.Coded {
        @Named("signingSecret")
        public var signingSecret: Svix.EndpointSecretRotateIn?

        public init(signingSecret: Svix.EndpointSecretRotateIn? = nil) {
            self.signingSecret = signingSecret
        }
    }
}

extension SvixContracts1.App.Autoconfig.Request.GetAppIdQuery.Status {
    public var description: String { rawValue }
}

extension SvixContracts1.App.Autoconfig.Request.GetAppIdQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case active
    }
}

extension SvixContracts1.App.Autoconfig.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Autoconfig.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Autoconfig.Request.RotateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Autoconfig.Request.RotateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
