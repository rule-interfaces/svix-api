import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinkInCommon: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var secret: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            secret: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.secret = secret
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}
