public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTokenOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("censoredToken")
        public var censoredToken: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, censoredToken: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.censoredToken = censoredToken
            self.createdAt = createdAt
            self.expiresAt = expiresAt
        }
    }
}
