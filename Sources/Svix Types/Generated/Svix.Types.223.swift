public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventOccurrenceOut: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String
        public var name: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON

        public init(eventId: String, name: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: JSON) {
            self.eventId = eventId
            self.name = name
            self.timestamp = timestamp
            self.data = data
        }
    }
}
