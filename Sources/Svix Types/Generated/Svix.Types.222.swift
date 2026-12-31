public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("nextAttempt")
        public var nextAttempt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        public var tags: [String]?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: Int64,
            statusText: Svix.EndpointMessageOut.StatusText,
            eventType: String,
            payload: JSON,
            id: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nextAttempt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventId: String? = nil,
            channels: [String]? = nil,
            tags: [String]? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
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

extension Svix.EndpointMessageOut.StatusText {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Svix.EndpointMessageOut {
    public enum StatusText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case pending
        case fail
        case sending
        case canceled
        case other(String)
    }
}
