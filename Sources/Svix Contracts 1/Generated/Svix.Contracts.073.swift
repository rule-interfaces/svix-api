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
public import Svix_Types

extension SvixContracts1.App.Msg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, msgId: String, _ query: SvixContracts1.App.Msg.Endpoint.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseMessageEndpointOut
            func resend(appId: String, msgId: String, endpointId: String, _ headers: SvixContracts1.App.Msg.Endpoint.Request.ResendHeaders) async throws(Svix.Failure) -> JSON
        }
    }
}

extension SvixContracts1.App.Msg.Endpoint: HTTP.Interface {}

extension SvixContracts1.App.Msg.Endpoint.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "endpoint"
        HTTP.Query.form(SvixContracts1.App.Msg.Endpoint.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Msg.Endpoint.Resend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "endpoint"
        \.endpointId
        "resend"
        HTTP.Header.record(SvixContracts1.App.Msg.Endpoint.Request.ResendHeaders.self)
    }
}

extension SvixContracts1.App.Msg.Endpoint {
    public enum Request {}
}

extension SvixContracts1.App.Msg.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?

        public init(limit: UInt64? = nil, iterator: String? = nil) {
            self.limit = limit
            self.iterator = iterator
        }
    }
}

extension SvixContracts1.App.Msg.Endpoint.Request {
    public struct ResendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Msg.Endpoint.Request.ResendHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Msg.Endpoint.Request.ResendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
