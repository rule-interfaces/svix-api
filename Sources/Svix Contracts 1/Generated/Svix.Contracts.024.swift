import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.Auth.OneTimeToken {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finalize: Finalize.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: SvixContracts1.Auth.OneTimeToken.Finalize.Request.CreateHeaders, _ request: SvixContracts1.Auth.OneTimeToken.Finalize.Request.Create) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.Auth.OneTimeToken.Finalize: HTTP.Interface {}

extension SvixContracts1.Auth.OneTimeToken.Finalize.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/one-time-token/finalize"
        HTTP.Header.record(SvixContracts1.Auth.OneTimeToken.Finalize.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.OneTimeToken.Finalize.Request.Create.self)
    }
}

extension SvixContracts1.Auth.OneTimeToken.Finalize {
    public enum Request {}
}

extension SvixContracts1.Auth.OneTimeToken.Finalize.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.OneTimeToken.Finalize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("oneTimeToken")
        public var oneTimeToken: String

        public init(oneTimeToken: String) {
            self.oneTimeToken = oneTimeToken
        }
    }
}

extension SvixContracts1.Auth.OneTimeToken.Finalize.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.OneTimeToken.Finalize.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
