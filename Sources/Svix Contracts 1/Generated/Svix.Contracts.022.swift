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

extension SvixContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var sink: SvixContracts1.Auth.Stream.Sink { get }
            func expireAll(streamId: String, _ headers: SvixContracts1.Auth.Stream.Request.ExpireAllHeaders, _ request: SvixContracts1.Auth.Stream.Request.ExpireAll) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.Auth.Stream: HTTP.Interface {}

extension SvixContracts1.Auth.Stream.ExpireAll: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/stream"
        \.streamId
        "expire-all"
        HTTP.Header.record(SvixContracts1.Auth.Stream.Request.ExpireAllHeaders.self)
        HTTP.Body.json(SvixContracts1.Auth.Stream.Request.ExpireAll.self)
    }
}

extension SvixContracts1.Auth.Stream {
    public enum Request {}
}

extension SvixContracts1.Auth.Stream.Request {
    public struct ExpireAllHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Auth.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpireAll: Hashable, Sendable, JSON.Coded {
        public var expiry: Int64?
        @Named("sessionIds")
        public var sessionIds: [String]?

        public init(expiry: Int64? = nil, sessionIds: [String]? = nil) {
            self.expiry = expiry
            self.sessionIds = sessionIds
        }
    }
}

extension SvixContracts1.Auth.Stream.Request.ExpireAllHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Auth.Stream.Request.ExpireAllHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
