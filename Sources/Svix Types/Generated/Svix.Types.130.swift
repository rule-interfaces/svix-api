public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTypeOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var deprecated: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("descriptionTranslations")
        public var descriptionTranslations: [String: String]?
        public var archived: Bool?
        public var schemas: JSON?
        @Named("groupName")
        public var groupName: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlag")
        public var featureFlag: String?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?

        public init(
            name: String,
            description: String,
            deprecated: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            descriptionTranslations: [String: String]? = nil,
            archived: Bool? = nil,
            schemas: JSON? = nil,
            groupName: String? = nil,
            featureFlags: [String]? = nil,
            featureFlag: String? = nil,
            featureFlagsQuery: String? = nil
        ) {
            self.name = name
            self.description = description
            self.deprecated = deprecated
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.descriptionTranslations = descriptionTranslations
            self.archived = archived
            self.schemas = schemas
            self.groupName = groupName
            self.featureFlags = featureFlags
            self.featureFlag = featureFlag
            self.featureFlagsQuery = featureFlagsQuery
        }
    }
}
