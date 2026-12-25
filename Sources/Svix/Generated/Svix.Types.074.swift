import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Svix.DestinationOut.Status
        @Named("currentIterator")
        public var currentIterator: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("batchSize")
        public var batchSize: Int64
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64
        public var metadata: [String: String]
        public var uid: String?
        @Named("failureReason")
        public var failureReason: String?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("nextRetryAt")
        public var nextRetryAt: String?

        public init(
            id: String,
            status: Svix.DestinationOut.Status,
            currentIterator: String,
            createdAt: String,
            updatedAt: String,
            batchSize: Int64,
            maxWaitSecs: Int64,
            metadata: [String: String],
            uid: String? = nil,
            failureReason: String? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            nextRetryAt: String? = nil
        ) {
            self.id = id
            self.status = status
            self.currentIterator = currentIterator
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.metadata = metadata
            self.uid = uid
            self.failureReason = failureReason
            self.eventTypes = eventTypes
            self.channels = channels
            self.nextRetryAt = nextRetryAt
        }
    }
}

extension Svix.DestinationOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case paused
        case disabled
        case retrying
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "paused": .paused
                case "disabled": .disabled
                case "retrying": .retrying
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .paused: "paused"
            case .disabled: "disabled"
            case .retrying: "retrying"
            case .other(let value): value
            }
        }
    }
}
