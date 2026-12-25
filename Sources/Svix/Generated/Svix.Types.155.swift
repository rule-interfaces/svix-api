import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollingEndpointMessageOut: Hashable, Sendable, JSON.Coded {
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
