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

extension Svix.API.Auth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppPortalAccess: AppPortalAccess.Interface, Sendable {
        public protocol Interface {
            func update(
                appId: String,
                _ headers: Svix.API.Auth.AppPortalAccess.Request.UpdateHeaders,
                _ request: Svix.API.Auth.AppPortalAccess.Request.Update
            ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut
        }
    }
}

extension Svix.API.Auth.AppPortalAccess: HTTP.Interface {}

extension Svix.API.Auth.AppPortalAccess.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/app-portal-access"
        \.appId
        HTTP.Header.record(Svix.API.Auth.AppPortalAccess.Request.UpdateHeaders.self)
        HTTP.Body.json(Svix.API.Auth.AppPortalAccess.Request.Update.self)
    }
}

extension Svix.API.Auth.AppPortalAccess {
    public enum Request {}
}

extension Svix.API.Auth.AppPortalAccess.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Auth.AppPortalAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var application: Svix.ApplicationIn?
        @Named("readOnly")
        public var readOnly: Bool?
        public var capabilities: [Svix.API.Auth.AppPortalAccess.Request.Update.Capabilities]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        public var expiry: Int64?
        @Named("sessionId")
        public var sessionId: String?

        public init(
            application: Svix.ApplicationIn? = nil,
            readOnly: Bool? = nil,
            capabilities: [Svix.API.Auth.AppPortalAccess.Request.Update.Capabilities]? = nil,
            featureFlags: [String]? = nil,
            expiry: Int64? = nil,
            sessionId: String? = nil
        ) {
            self.application = application
            self.readOnly = readOnly
            self.capabilities = capabilities
            self.featureFlags = featureFlags
            self.expiry = expiry
            self.sessionId = sessionId
        }
    }
}

extension Svix.API.Auth.AppPortalAccess.Request.Update {
    public enum Capabilities: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case viewBase
        case viewEndpointSecret
        case manageEndpointSecret
        case manageTransformations
        case createAttempts
        case manageEndpoint
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "ViewBase": .viewBase
                case "ViewEndpointSecret": .viewEndpointSecret
                case "ManageEndpointSecret": .manageEndpointSecret
                case "ManageTransformations": .manageTransformations
                case "CreateAttempts": .createAttempts
                case "ManageEndpoint": .manageEndpoint
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .viewBase: "ViewBase"
            case .viewEndpointSecret: "ViewEndpointSecret"
            case .manageEndpointSecret: "ManageEndpointSecret"
            case .manageTransformations: "ManageTransformations"
            case .createAttempts: "CreateAttempts"
            case .manageEndpoint: "ManageEndpoint"
            case .other(let value): value
            }
        }
    }
}
