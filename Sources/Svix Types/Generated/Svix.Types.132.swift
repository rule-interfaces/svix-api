public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentOut: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventTypes")
        public var eventTypes: [Svix.EventTypeOut]
        public var connectors: [Svix.ConnectorOut]
        public var version: Int64?
        public var settings: JSON?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, eventTypes: [Svix.EventTypeOut], connectors: [Svix.ConnectorOut], version: Int64? = nil, settings: JSON? = nil) {
            self.createdAt = createdAt
            self.eventTypes = eventTypes
            self.connectors = connectors
            self.version = version
            self.settings = settings
        }
    }
}
