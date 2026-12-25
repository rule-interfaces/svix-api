import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var metadata: [String: String]
        public var uid: String?
        @Named("throttleRate")
        public var throttleRate: Int64?

        public init(name: String, id: String, createdAt: String, updatedAt: String, metadata: [String: String], uid: String? = nil, throttleRate: Int64? = nil) {
            self.name = name
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.uid = uid
            self.throttleRate = throttleRate
        }
    }
}
