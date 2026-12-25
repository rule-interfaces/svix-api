import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUsageStatsOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Svix.AppUsageStatsOut.Status
        public var task: Svix.AppUsageStatsOut.Task
        @Named("updatedAt")
        public var updatedAt: String
        @Named("unresolvedAppIds")
        public var unresolvedAppIds: [String]

        public init(id: String, status: Svix.AppUsageStatsOut.Status, task: Svix.AppUsageStatsOut.Task, updatedAt: String, unresolvedAppIds: [String]) {
            self.id = id
            self.status = status
            self.task = task
            self.updatedAt = updatedAt
            self.unresolvedAppIds = unresolvedAppIds
        }
    }
}

extension Svix.AppUsageStatsOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case running
        case finished
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "running": .running
                case "finished": .finished
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .running: "running"
            case .finished: "finished"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension Svix.AppUsageStatsOut {
    public enum Task: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case endpointReplay
        case endpointRecover
        case applicationStats
        case messageBroadcast
        case sdkGenerate
        case eventTypeAggregate
        case applicationPurgeContent
        case endpointBulkReplay
        case other(String)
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
        public var rawValue: String {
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
}
