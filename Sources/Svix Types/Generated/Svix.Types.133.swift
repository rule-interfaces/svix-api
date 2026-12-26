import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTypeIn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        @Named("descriptionTranslations")
        public var descriptionTranslations: [String: String]?
        public var archived: Bool?
        public var deprecated: Bool?
        public var schemas: JSON?
        @Named("groupName")
        public var groupName: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?

        public init(
            name: String,
            description: String,
            descriptionTranslations: [String: String]? = nil,
            archived: Bool? = nil,
            deprecated: Bool? = nil,
            schemas: JSON? = nil,
            groupName: String? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil
        ) {
            self.name = name
            self.description = description
            self.descriptionTranslations = descriptionTranslations
            self.archived = archived
            self.deprecated = deprecated
            self.schemas = schemas
            self.groupName = groupName
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
        }
    }
}
