import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Svix.API.Auth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StreamLogout: StreamLogout.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: Svix.API.Auth.StreamLogout.Request.CreateHeaders) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Auth.StreamLogout: HTTP.Interface {}

extension Svix.API.Auth.StreamLogout.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/stream-logout"
        HTTP.Header.record(Svix.API.Auth.StreamLogout.Request.CreateHeaders.self)
    }
}

extension Svix.API.Auth.StreamLogout {
    public enum Request {}
}

extension Svix.API.Auth.StreamLogout.Request {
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
