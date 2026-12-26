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

extension SvixContracts2.Ingest.Source.Token {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                sourceId: String,
                _ headers: SvixContracts2.Ingest.Source.Token.Rotate.Request.CreateHeaders,
                _ request: SvixContracts2.Ingest.Source.Token.Rotate.Request.Create
            ) async throws(Svix.Failure) -> Svix.RotateTokenOut
        }
    }
}

extension SvixContracts2.Ingest.Source.Token.Rotate: HTTP.Interface {}

extension SvixContracts2.Ingest.Source.Token.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        \.sourceId
        "token/rotate"
        HTTP.Header.record(SvixContracts2.Ingest.Source.Token.Rotate.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Ingest.Source.Token.Rotate.Request.Create.self)
    }
}

extension SvixContracts2.Ingest.Source.Token.Rotate {
    public enum Request {}
}

extension SvixContracts2.Ingest.Source.Token.Rotate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Ingest.Source.Token.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: UInt32?

        public init(gracePeriodSeconds: UInt32? = nil) {
            self.gracePeriodSeconds = gracePeriodSeconds
        }
    }
}

extension SvixContracts2.Ingest.Source.Token.Rotate.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Ingest.Source.Token.Rotate.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
