public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackgroundTaskOut: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        public var id: String
        public var status: Svix.BackgroundTaskOut.Status
        public var task: Svix.BackgroundTaskOut.Task
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(data: JSON, id: String, status: Svix.BackgroundTaskOut.Status, task: Svix.BackgroundTaskOut.Task, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.data = data
            self.id = id
            self.status = status
            self.task = task
            self.updatedAt = updatedAt
        }
    }
}

extension Svix.BackgroundTaskOut.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "finished": .finished
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .finished: "finished"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Svix.BackgroundTaskOut.Task {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endpoint.replay": .endpointReplay
            case "endpoint.recover": .endpointRecover
            case "application.stats": .applicationStats
            case "message.broadcast": .messageBroadcast
            case "sdk.generate": .sdkGenerate
            case "event-type.aggregate": .eventTypeAggregate
            case "application.purge_content": .applicationPurgeContent
            case "endpoint.bulk-replay": .endpointBulkReplay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endpointReplay: "endpoint.replay"
        case .endpointRecover: "endpoint.recover"
        case .applicationStats: "application.stats"
        case .messageBroadcast: "message.broadcast"
        case .sdkGenerate: "sdk.generate"
        case .eventTypeAggregate: "event-type.aggregate"
        case .applicationPurgeContent: "application.purge_content"
        case .endpointBulkReplay: "endpoint.bulk-replay"
        case .other(let value): value
        }
    }
}

extension Svix.BackgroundTaskOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case finished
        case failed
        case other(String)
    }
}

extension Svix.BackgroundTaskOut {
    public enum Task: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endpointReplay
        case endpointRecover
        case applicationStats
        case messageBroadcast
        case sdkGenerate
        case eventTypeAggregate
        case applicationPurgeContent
        case endpointBulkReplay
        case other(String)
    }
}
