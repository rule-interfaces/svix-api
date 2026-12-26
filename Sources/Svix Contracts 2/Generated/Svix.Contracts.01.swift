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

extension SvixContracts2.EventType.List {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts2.EventType.List.All.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut
        }
    }
}

extension SvixContracts2.EventType.List.All: HTTP.Interface {}

extension SvixContracts2.EventType.List.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type/list/all"
        HTTP.Query.form(SvixContracts2.EventType.List.All.Request.GetQuery.self)
    }
}

extension SvixContracts2.EventType.List.All {
    public enum Request {}
}

extension SvixContracts2.EventType.List.All.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var iterator: String?
        public var archiveStatus: SvixContracts2.EventType.List.All.Request.GetQuery.ArchiveStatus?

        public init(iterator: String? = nil, archiveStatus: SvixContracts2.EventType.List.All.Request.GetQuery.ArchiveStatus? = nil) {
            self.iterator = iterator
            self.archiveStatus = archiveStatus
        }
    }
}

extension SvixContracts2.EventType.List.All.Request.GetQuery.ArchiveStatus {
    public var description: String { rawValue }
}

extension SvixContracts2.EventType.List.All.Request.GetQuery {
    public enum ArchiveStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case all
    }
}
