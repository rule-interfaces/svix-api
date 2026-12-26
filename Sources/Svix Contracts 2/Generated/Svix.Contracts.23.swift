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

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BackgroundTask: BackgroundTask.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts2.BackgroundTask.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseBackgroundTaskOut
            func get(taskId: String) async throws(Svix.Failure) -> Svix.BackgroundTaskOut
        }
    }
}

extension SvixContracts2.BackgroundTask: HTTP.Interface {}

extension SvixContracts2.BackgroundTask.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/background-task"
        HTTP.Query.form(SvixContracts2.BackgroundTask.Request.GetQuery.self)
    }
}

extension SvixContracts2.BackgroundTask.GetTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/background-task"
        \.taskId
    }
}

extension SvixContracts2.BackgroundTask {
    public enum Request {}
}

extension SvixContracts2.BackgroundTask.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: SvixContracts2.BackgroundTask.Request.GetQuery.Status?
        public var task: SvixContracts2.BackgroundTask.Request.GetQuery.Task?
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.BackgroundTask.Request.GetQuery.Order?

        public init(
            status: SvixContracts2.BackgroundTask.Request.GetQuery.Status? = nil,
            task: SvixContracts2.BackgroundTask.Request.GetQuery.Task? = nil,
            limit: UInt64? = nil,
            iterator: String? = nil,
            order: SvixContracts2.BackgroundTask.Request.GetQuery.Order? = nil
        ) {
            self.status = status
            self.task = task
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.BackgroundTask.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension SvixContracts2.BackgroundTask.Request.GetQuery.Task {
    public var description: String { rawValue }
}

extension SvixContracts2.BackgroundTask.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.BackgroundTask.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case running
        case finished
        case failed
    }
}

extension SvixContracts2.BackgroundTask.Request.GetQuery {
    public enum Task: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case endpointReplay = "endpoint.replay"
        case endpointRecover = "endpoint.recover"
        case applicationStats = "application.stats"
        case messageBroadcast = "message.broadcast"
        case sdkGenerate = "sdk.generate"
        case eventTypeAggregate = "event-type.aggregate"
        case applicationPurgeContent = "application.purge_content"
        case endpointBulkReplay = "endpoint.bulk-replay"
    }
}

extension SvixContracts2.BackgroundTask.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}
