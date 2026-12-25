import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOAuthGrantUserOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        @Named("fullName")
        public var fullName: String

        public init(id: String, email: String, fullName: String) {
            self.id = id
            self.email = email
            self.fullName = fullName
        }
    }
}
