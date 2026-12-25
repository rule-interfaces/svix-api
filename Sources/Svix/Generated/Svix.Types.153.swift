import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointMessageOut: Hashable, Sendable, JSON.Coded {
        public var status: Int64
        @Named("statusText")
        public var statusText: Svix.EndpointMessageOut.StatusText
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        public var id: String
        public var timestamp: String
        @Named("nextAttempt")
        public var nextAttempt: String?
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        public var tags: [String]?
        @Named("deliverAt")
        public var deliverAt: String?

        public init(
            status: Int64,
            statusText: Svix.EndpointMessageOut.StatusText,
            eventType: String,
            payload: JSON,
            id: String,
            timestamp: String,
            nextAttempt: String? = nil,
            eventId: String? = nil,
            channels: [String]? = nil,
            tags: [String]? = nil,
            deliverAt: String? = nil
        ) {
            self.status = status
            self.statusText = statusText
            self.eventType = eventType
            self.payload = payload
            self.id = id
            self.timestamp = timestamp
            self.nextAttempt = nextAttempt
            self.eventId = eventId
            self.channels = channels
            self.tags = tags
            self.deliverAt = deliverAt
        }
    }
}

extension Svix.EndpointMessageOut {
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
