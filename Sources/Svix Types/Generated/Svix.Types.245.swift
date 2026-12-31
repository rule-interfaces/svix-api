public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollingEndpointMessageOut: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        public var id: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var headers: [String: String]?
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        public var tags: [String]?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            eventType: String,
            payload: JSON,
            id: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            headers: [String: String]? = nil,
            eventId: String? = nil,
            channels: [String]? = nil,
            tags: [String]? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.eventType = eventType
            self.payload = payload
            self.id = id
            self.timestamp = timestamp
            self.headers = headers
            self.eventId = eventId
            self.channels = channels
            self.tags = tags
            self.deliverAt = deliverAt
        }
    }
}
