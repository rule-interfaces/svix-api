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

extension SvixContracts2.Ingest.Source {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Log: Log.Interface, Sendable {
        public protocol Interface {
            func get(sourceId: String, _ query: SvixContracts2.Ingest.Source.Log.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseIngestLogOut
        }
    }
}

extension SvixContracts2.Ingest.Source.Log: HTTP.Interface {}

extension SvixContracts2.Ingest.Source.Log.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "log"
        HTTP.Query.form(SvixContracts2.Ingest.Source.Log.Request.GetQuery.self)
    }
}

extension SvixContracts2.Ingest.Source.Log {
    public enum Request {}
}

extension SvixContracts2.Ingest.Source.Log.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Ingest.Source.Log.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Ingest.Source.Log.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.Ingest.Source.Log.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Ingest.Source.Log.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}
