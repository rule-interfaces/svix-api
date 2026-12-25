public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BackgroundTask: BackgroundTask.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.BackgroundTask.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseBackgroundTaskOut
            func get(taskId: String) async throws(Svix.Failure) -> Svix.BackgroundTaskOut
        }
    }
}

extension Svix.API.BackgroundTask: HTTP.Interface {}

extension Svix.API.BackgroundTask.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/background-task"
        HTTP.Query.form(Svix.API.BackgroundTask.Request.GetQueryQuery.self)
    }
}

extension Svix.API.BackgroundTask.GetTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/background-task"
        \.taskId
    }
}

extension Svix.API.BackgroundTask {
    public enum Request {}
}

extension Svix.API.BackgroundTask.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var status: Svix.API.BackgroundTask.Request.GetQueryQuery.Status?
        public var task: Svix.API.BackgroundTask.Request.GetQueryQuery.Task?
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.BackgroundTask.Request.GetQueryQuery.Order?

        public init(
            status: Svix.API.BackgroundTask.Request.GetQueryQuery.Status? = nil,
            task: Svix.API.BackgroundTask.Request.GetQueryQuery.Task? = nil,
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.BackgroundTask.Request.GetQueryQuery.Order? = nil
        ) {
            self.status = status
            self.task = task
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.BackgroundTask.Request.GetQueryQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case running
        case finished
        case failed
    }
}

extension Svix.API.BackgroundTask.Request.GetQueryQuery {
    public enum Task: String, Hashable, Sendable, Form.Coded {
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

extension Svix.API.BackgroundTask.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
