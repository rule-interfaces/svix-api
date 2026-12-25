import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiTokenCensoredOut: Hashable, Sendable, JSON.Coded {
        @Named("censoredToken")
        public var censoredToken: String
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        public var name: String?
        @Named("expiresAt")
        public var expiresAt: String?
        public var scopes: [String]?

        public init(censoredToken: String, id: String, createdAt: String, name: String? = nil, expiresAt: String? = nil, scopes: [String]? = nil) {
            self.censoredToken = censoredToken
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}
