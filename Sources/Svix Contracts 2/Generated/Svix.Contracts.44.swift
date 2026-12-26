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

extension SvixContracts2.OperationalWebhook.Endpoint.Secret {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                endpointId: String,
                _ headers: SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders,
                _ request: SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.Create
            ) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate: HTTP.Interface {}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/operational-webhook/endpoint"
        \.endpointId
        "secret/rotate"
        HTTP.Header.record(SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.Create.self)
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate {
    public enum Request {}
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: UInt32?

        public init(key: String? = nil, gracePeriodSeconds: UInt32? = nil) {
            self.key = key
            self.gracePeriodSeconds = gracePeriodSeconds
        }
    }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
