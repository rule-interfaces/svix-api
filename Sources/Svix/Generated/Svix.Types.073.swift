import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(name: String, id: String, createdAt: String, updatedAt: String, featureFlags: [String]? = nil) {
            self.name = name
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.featureFlags = featureFlags
        }
    }
}
