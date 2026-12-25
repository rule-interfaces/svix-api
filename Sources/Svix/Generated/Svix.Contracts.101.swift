public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.EventType.List {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.EventType.List.All.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut
        }
    }
}

extension Svix.API.EventType.List.All: HTTP.Interface {}

extension Svix.API.EventType.List.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type/list/all"
        HTTP.Query.form(Svix.API.EventType.List.All.Request.GetQuery.self)
    }
}

extension Svix.API.EventType.List.All {
    public enum Request {}
}

extension Svix.API.EventType.List.All.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var iterator: String?
        public var archiveStatus: Svix.API.EventType.List.All.Request.GetQuery.ArchiveStatus?

        public init(iterator: String? = nil, archiveStatus: Svix.API.EventType.List.All.Request.GetQuery.ArchiveStatus? = nil) {
            self.iterator = iterator
            self.archiveStatus = archiveStatus
        }
    }
}

extension Svix.API.EventType.List.All.Request.GetQuery {
    public enum ArchiveStatus: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
        case all
    }
}
