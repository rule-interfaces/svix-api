import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollerV2MessageOut: Hashable, Sendable, JSON.Coded {
        public var offset: Int64
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        public var id: String
        public var timestamp: String
        public var headers: [String: String]?
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        public var tags: [String]?
        @Named("deliverAt")
        public var deliverAt: String?

        public init(
            offset: Int64,
            eventType: String,
            payload: JSON,
            id: String,
            timestamp: String,
            headers: [String: String]? = nil,
            eventId: String? = nil,
            channels: [String]? = nil,
            tags: [String]? = nil,
            deliverAt: String? = nil
        ) {
            self.offset = offset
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
