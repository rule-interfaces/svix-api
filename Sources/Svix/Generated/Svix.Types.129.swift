import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationalWebhookEndpointOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String
        public var description: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var metadata: [String: String]
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?

        public init(
            id: String,
            url: String,
            description: String,
            createdAt: String,
            updatedAt: String,
            metadata: [String: String],
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil
        ) {
            self.id = id
            self.url = url
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
        }
    }
}
