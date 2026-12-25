import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointIn: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var secret: String?
        public var metadata: [String: String]?
        public var headers: [String: String]?

        public init(
            url: String,
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            secret: String? = nil,
            metadata: [String: String]? = nil,
            headers: [String: String]? = nil
        ) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.secret = secret
            self.metadata = metadata
            self.headers = headers
        }
    }
}
