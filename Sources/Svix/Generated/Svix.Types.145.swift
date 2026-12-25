import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOAuthGrantOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String
        @Named("clientName")
        public var clientName: String
        @Named("createdAt")
        public var createdAt: String
        @Named("expiresAt")
        public var expiresAt: String
        @Named("lastUsedAt")
        public var lastUsedAt: String?
        public var user: Svix.McpOAuthGrantUserOut?

        public init(id: String, clientId: String, clientName: String, createdAt: String, expiresAt: String, lastUsedAt: String? = nil, user: Svix.McpOAuthGrantUserOut? = nil) {
            self.id = id
            self.clientId = clientId
            self.clientName = clientName
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
            self.user = user
        }
    }
}
