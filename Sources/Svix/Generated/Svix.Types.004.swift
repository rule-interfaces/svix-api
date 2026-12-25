import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiTokenOut: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        public var name: String?
        @Named("expiresAt")
        public var expiresAt: String?
        public var scopes: [String]?

        public init(token: String, id: String, createdAt: String, name: String? = nil, expiresAt: String? = nil, scopes: [String]? = nil) {
            self.token = token
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}
