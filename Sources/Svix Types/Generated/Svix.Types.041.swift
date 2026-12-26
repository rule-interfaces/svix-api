public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigV1Out: Hashable, Sendable, JSON.Coded {
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String
        @Named("endpId")
        public var endpId: String

        public init(updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, token: String, endpId: String) {
            self.updatedAt = updatedAt
            self.token = token
            self.endpId = endpId
        }
    }
}
