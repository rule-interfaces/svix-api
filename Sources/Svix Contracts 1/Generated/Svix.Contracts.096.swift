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

extension SvixContracts1.App.Destination.PollingEndpoint.Token {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                appId: String,
                destinationId: String,
                _ headers: SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.CreateHeaders,
                _ request: SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate: HTTP.Interface {}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "polling-endpoint/token/rotate"
        HTTP.Header.record(SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.Create.self)
    }
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate {
    public enum Request {}
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiry: Int64?
        @Named("oldTokenExpiry")
        public var oldTokenExpiry: Int64?

        public init(expiry: Int64? = nil, oldTokenExpiry: Int64? = nil) {
            self.expiry = expiry
            self.oldTokenExpiry = oldTokenExpiry
        }
    }
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
