import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var metadata: [String: String]
        public var url: String
        public var description: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var expiry: String?

        public init(
            id: String,
            metadata: [String: String],
            url: String,
            description: String,
            createdAt: String,
            updatedAt: String,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            expiry: String? = nil
        ) {
            self.id = id
            self.metadata = metadata
            self.url = url
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.expiry = expiry
        }
    }
}
