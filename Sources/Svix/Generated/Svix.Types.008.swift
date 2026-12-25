import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalApiTokenCensoredOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("censoredToken")
        public var censoredToken: String
        @Named("createdAt")
        public var createdAt: String
        public var name: String?
        @Named("expiresAt")
        public var expiresAt: String?
        public var scopes: [String]?

        public init(id: String, censoredToken: String, createdAt: String, name: String? = nil, expiresAt: String? = nil, scopes: [String]? = nil) {
            self.id = id
            self.censoredToken = censoredToken
            self.createdAt = createdAt
            self.name = name
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}
