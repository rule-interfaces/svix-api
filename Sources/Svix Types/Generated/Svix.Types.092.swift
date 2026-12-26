public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String
        public var id: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, token: String, id: String) {
            self.createdAt = createdAt
            self.token = token
            self.id = id
        }
    }
}
