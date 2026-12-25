import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTokenOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("censoredToken")
        public var censoredToken: String
        @Named("createdAt")
        public var createdAt: String
        @Named("expiresAt")
        public var expiresAt: String

        public init(id: String, censoredToken: String, createdAt: String, expiresAt: String) {
            self.id = id
            self.censoredToken = censoredToken
            self.createdAt = createdAt
            self.expiresAt = expiresAt
        }
    }
}
