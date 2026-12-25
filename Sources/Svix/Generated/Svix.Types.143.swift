import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestSourceOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var metadata: [String: String]
        public var uid: String?
        @Named("ingestUrl")
        public var ingestUrl: String?

        public init(id: String, name: String, createdAt: String, updatedAt: String, metadata: [String: String], uid: String? = nil, ingestUrl: String? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.uid = uid
            self.ingestUrl = ingestUrl
        }
    }
}
