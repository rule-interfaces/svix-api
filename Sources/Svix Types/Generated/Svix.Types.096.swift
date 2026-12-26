public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventOut: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var payload: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(eventType: String, payload: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.eventType = eventType
            self.payload = payload
            self.timestamp = timestamp
        }
    }
}
