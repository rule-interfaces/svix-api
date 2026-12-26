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

extension SvixContracts1.App.Endpoint.Transformation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func create(
                appId: String,
                endpointId: String,
                _ headers: SvixContracts1.App.Endpoint.Transformation.Simulate.Request.CreateHeaders,
                _ request: SvixContracts1.App.Endpoint.Transformation.Simulate.Request.Create
            ) async throws(Svix.Failure) -> Svix.TransformationSimulateOut
        }
    }
}

extension SvixContracts1.App.Endpoint.Transformation.Simulate: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Transformation.Simulate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "transformation/simulate"
        HTTP.Header.record(SvixContracts1.App.Endpoint.Transformation.Simulate.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Endpoint.Transformation.Simulate.Request.Create.self)
    }
}

extension SvixContracts1.App.Endpoint.Transformation.Simulate {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Transformation.Simulate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Endpoint.Transformation.Simulate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        public var channels: [String]?
        public var variables: [String: String]?

        public init(code: String, eventType: String, payload: JSON, channels: [String]? = nil, variables: [String: String]? = nil) {
            self.code = code
            self.eventType = eventType
            self.payload = payload
            self.channels = channels
            self.variables = variables
        }
    }
}

extension SvixContracts1.App.Endpoint.Transformation.Simulate.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Endpoint.Transformation.Simulate.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
