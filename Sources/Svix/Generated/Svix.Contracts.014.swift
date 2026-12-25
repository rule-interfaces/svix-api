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
    public struct StreamPortalAccess: StreamPortalAccess.Interface, Sendable {
        public protocol Interface {
            func update(
                streamId: String,
                _ headers: Svix.API.Auth.StreamPortalAccess.Request.UpdateHeaders,
                _ request: Svix.API.Auth.StreamPortalAccess.Request.Update
            ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut
        }
    }
}

extension Svix.API.Auth.StreamPortalAccess: HTTP.Interface {}

extension Svix.API.Auth.StreamPortalAccess.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/stream-portal-access"
        \.streamId
        HTTP.Header.record(Svix.API.Auth.StreamPortalAccess.Request.UpdateHeaders.self)
        HTTP.Body.json(Svix.API.Auth.StreamPortalAccess.Request.Update.self)
    }
}

extension Svix.API.Auth.StreamPortalAccess {
    public enum Request {}
}

extension Svix.API.Auth.StreamPortalAccess.Request {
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

extension Svix.API.Auth.StreamPortalAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("featureFlags")
        public var featureFlags: [String]?
        public var expiry: Int64?
        @Named("sessionId")
        public var sessionId: String?

        public init(featureFlags: [String]? = nil, expiry: Int64? = nil, sessionId: String? = nil) {
            self.featureFlags = featureFlags
            self.expiry = expiry
            self.sessionId = sessionId
        }
    }
}
