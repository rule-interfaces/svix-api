import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEventTypeOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var deprecated: Bool
        public var archived: Bool
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(name: String, createdAt: String, updatedAt: String, deprecated: Bool, archived: Bool, description: String? = nil, featureFlags: [String]? = nil) {
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deprecated = deprecated
            self.archived = archived
            self.description = description
            self.featureFlags = featureFlags
        }
    }
}
