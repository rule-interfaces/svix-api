import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventOut: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var payload: String
        public var timestamp: String

        public init(eventType: String, payload: String, timestamp: String) {
            self.eventType = eventType
            self.payload = payload
            self.timestamp = timestamp
        }
    }
}
