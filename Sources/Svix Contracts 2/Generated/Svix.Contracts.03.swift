public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts2.EventType.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenapiJson: OpenapiJson.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts2.EventType.Export.OpenapiJson.Request.GetQuery) async throws(Svix.Failure) -> Svix.ExportEventTypeJsonOut
        }
    }
}

extension SvixContracts2.EventType.Export.OpenapiJson: HTTP.Interface {}

extension SvixContracts2.EventType.Export.OpenapiJson.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type/export/openapi.json"
        HTTP.Query.form(SvixContracts2.EventType.Export.OpenapiJson.Request.GetQuery.self)
    }
}

extension SvixContracts2.EventType.Export.OpenapiJson {
    public enum Request {}
}

extension SvixContracts2.EventType.Export.OpenapiJson.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
        }
    }
}
