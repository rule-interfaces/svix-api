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

extension SvixContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppPortalAccess: AppPortalAccess.Interface, Sendable {
        public protocol Interface {
            func update(
                appId: String,
                _ headers: SvixContracts1.Auth.AppPortalAccess.Request.UpdateHeaders,
                _ request: SvixContracts1.Auth.AppPortalAccess.Request.Update
            ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut
        }
    }
}

extension SvixContracts1.Auth.AppPortalAccess: HTTP.Interface {}

extension SvixContracts1.Auth.AppPortalAccess.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/app-portal-access"
        \.appId
        HTTP.Header.record(SvixContracts1.Auth.AppPortalAccess.Request.UpdateHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.AppPortalAccess.Request.Update.self)
    }
}

extension SvixContracts1.Auth.AppPortalAccess {
    public enum Request {}
}

extension SvixContracts1.Auth.AppPortalAccess.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.AppPortalAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var application: Svix.ApplicationIn?
        @Named("readOnly")
        public var readOnly: Bool?
        public var capabilities: [SvixContracts1.Auth.AppPortalAccess.Request.Update.Capabilities]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        public var expiry: UInt64?
        @Named("sessionId")
        public var sessionId: String?

        public init(
            application: Svix.ApplicationIn? = nil,
            readOnly: Bool? = nil,
            capabilities: [SvixContracts1.Auth.AppPortalAccess.Request.Update.Capabilities]? = nil,
            featureFlags: [String]? = nil,
            expiry: UInt64? = nil,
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

extension SvixContracts1.Auth.AppPortalAccess.Request.UpdateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.AppPortalAccess.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.AppPortalAccess.Request.Update.Capabilities {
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

    public var rawValue: String { description }

    public var description: String {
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

extension SvixContracts1.Auth.AppPortalAccess.Request.Update {
    public enum Capabilities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case viewBase
        case viewEndpointSecret
        case manageEndpointSecret
        case manageTransformations
        case createAttempts
        case manageEndpoint
        case other(String)
    }
}
