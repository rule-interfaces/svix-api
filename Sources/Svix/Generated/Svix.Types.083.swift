import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationAttemptOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("destinationId")
        public var destinationId: String
        public var status: Int64
        @Named("statusText")
        public var statusText: Svix.DestinationAttemptOut.StatusText
        @Named("numEvents")
        public var numEvents: Int64
        @Named("responseDurationMs")
        public var responseDurationMs: Int64
        public var response: JSON
        public var timestamp: String
        @Named("firstMsgId")
        public var firstMsgId: String?
        @Named("lastMsgId")
        public var lastMsgId: String?

        public init(
            id: String,
            destinationId: String,
            status: Int64,
            statusText: Svix.DestinationAttemptOut.StatusText,
            numEvents: Int64,
            responseDurationMs: Int64,
            response: JSON,
            timestamp: String,
            firstMsgId: String? = nil,
            lastMsgId: String? = nil
        ) {
            self.id = id
            self.destinationId = destinationId
            self.status = status
            self.statusText = statusText
            self.numEvents = numEvents
            self.responseDurationMs = responseDurationMs
            self.response = response
            self.timestamp = timestamp
            self.firstMsgId = firstMsgId
            self.lastMsgId = lastMsgId
        }
    }
}

extension Svix.DestinationAttemptOut {
    public enum StatusText: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case success
        case pending
        case fail
        case sending
        case canceled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "success": .success
                case "pending": .pending
                case "fail": .fail
                case "sending": .sending
                case "canceled": .canceled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .success: "success"
            case .pending: "pending"
            case .fail: "fail"
            case .sending: "sending"
            case .canceled: "canceled"
            case .other(let value): value
            }
        }
    }
}
