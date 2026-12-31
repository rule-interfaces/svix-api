public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEventTypeOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deprecated: Bool
        public var archived: Bool
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deprecated: Bool,
            archived: Bool,
            description: String? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deprecated = deprecated
            self.archived = archived
            self.description = description
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
        }
    }
}
