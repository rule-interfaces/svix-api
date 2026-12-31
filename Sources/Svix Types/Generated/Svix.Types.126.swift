public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationOut: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: [String: String]
        public var uid: String?
        @Named("throttleRate")
        public var throttleRate: Int64?

        public init(
            name: String,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: [String: String],
            uid: String? = nil,
            throttleRate: Int64? = nil
        ) {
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
