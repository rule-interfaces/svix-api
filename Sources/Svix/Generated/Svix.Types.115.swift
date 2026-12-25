import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinkAttemptOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("sinkId")
        public var sinkId: String
        public var status: Int64
        @Named("statusText")
        public var statusText: Svix.SinkAttemptOut.StatusText
        @Named("firstEventId")
        public var firstEventId: String
        @Named("lastEventId")
        public var lastEventId: String
        @Named("numEvents")
        public var numEvents: Int64
        @Named("responseDurationMs")
        public var responseDurationMs: Int64
        public var response: JSON
        public var timestamp: String

        public init(
            id: String,
            sinkId: String,
            status: Int64,
            statusText: Svix.SinkAttemptOut.StatusText,
            firstEventId: String,
            lastEventId: String,
            numEvents: Int64,
            responseDurationMs: Int64,
            response: JSON,
            timestamp: String
        ) {
            self.id = id
            self.sinkId = sinkId
            self.status = status
            self.statusText = statusText
            self.firstEventId = firstEventId
            self.lastEventId = lastEventId
            self.numEvents = numEvents
            self.responseDurationMs = responseDurationMs
            self.response = response
            self.timestamp = timestamp
        }
    }
}

extension Svix.SinkAttemptOut {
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
