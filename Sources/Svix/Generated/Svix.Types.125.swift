import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var metadata: [String: String]
        public var uid: String?
        public var name: String?

        public init(id: String, createdAt: String, updatedAt: String, metadata: [String: String], uid: String? = nil, name: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.uid = uid
            self.name = name
        }
    }
}
