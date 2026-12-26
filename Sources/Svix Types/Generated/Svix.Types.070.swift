public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(name: String, id: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, featureFlags: [String]? = nil) {
            self.name = name
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.featureFlags = featureFlags
        }
    }
}
