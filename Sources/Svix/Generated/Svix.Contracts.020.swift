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

extension Svix.API.Auth.OneTimeToken {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exchange: Exchange.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Svix.API.Auth.OneTimeToken.Exchange.Request.CreateHeaders,
                _ request: Svix.API.Auth.OneTimeToken.Exchange.Request.Create
            ) async throws(Svix.Failure) -> Svix.OneTimeTokenOut
        }
    }
}

extension Svix.API.Auth.OneTimeToken.Exchange: HTTP.Interface {}

extension Svix.API.Auth.OneTimeToken.Exchange.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/one-time-token/exchange"
        HTTP.Header.record(Svix.API.Auth.OneTimeToken.Exchange.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Auth.OneTimeToken.Exchange.Request.Create.self)
    }
}

extension Svix.API.Auth.OneTimeToken.Exchange {
    public enum Request {}
}

extension Svix.API.Auth.OneTimeToken.Exchange.Request {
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

extension Svix.API.Auth.OneTimeToken.Exchange.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("oneTimeToken")
        public var oneTimeToken: String

        public init(oneTimeToken: String) {
            self.oneTimeToken = oneTimeToken
        }
    }
}
