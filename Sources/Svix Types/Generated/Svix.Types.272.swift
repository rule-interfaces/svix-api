import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostHogSimulatedEvent: Hashable, Sendable, JSON.Coded {
        public var properties: JSON
        public var event: String?
        @Named("distinctId")
        public var distinctId: String?
        public var timestamp: String?

        public init(properties: JSON, event: String? = nil, distinctId: String? = nil, timestamp: String? = nil) {
            self.properties = properties
            self.event = event
            self.distinctId = distinctId
            self.timestamp = timestamp
        }
    }
}
