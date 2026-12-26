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
import JSON
public import Svix_Types

extension SvixContracts2.EventType.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openapi: Openapi.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: SvixContracts2.EventType.Export.Openapi.Request.CreateHeaders) async throws(Svix.Failure) -> Svix.ExportEventTypeOut
        }
    }
}

extension SvixContracts2.EventType.Export.Openapi: HTTP.Interface {}

extension SvixContracts2.EventType.Export.Openapi.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/event-type/export/openapi"
        HTTP.Header.record(SvixContracts2.EventType.Export.Openapi.Request.CreateHeaders.self)
    }
}

extension SvixContracts2.EventType.Export.Openapi {
    public enum Request {}
}

extension SvixContracts2.EventType.Export.Openapi.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.EventType.Export.Openapi.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.EventType.Export.Openapi.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
