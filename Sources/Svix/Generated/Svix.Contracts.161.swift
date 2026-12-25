public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Ingest.Source {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Log: Log.Interface, Sendable {
        public protocol Interface {
            func get(sourceId: String, _ query: Svix.API.Ingest.Source.Log.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseIngestLogOut
        }
    }
}

extension Svix.API.Ingest.Source.Log: HTTP.Interface {}

extension Svix.API.Ingest.Source.Log.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "log"
        HTTP.Query.form(Svix.API.Ingest.Source.Log.Request.GetQuery.self)
    }
}

extension Svix.API.Ingest.Source.Log {
    public enum Request {}
}

extension Svix.API.Ingest.Source.Log.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Ingest.Source.Log.Request.GetQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Ingest.Source.Log.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Ingest.Source.Log.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
