import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var token: String
        public var id: String

        public init(createdAt: String, token: String, id: String) {
            self.createdAt = createdAt
            self.token = token
            self.id = id
        }
    }
}
