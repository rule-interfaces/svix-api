public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalApiTokenCensoredOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("censoredToken")
        public var censoredToken: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?

        public init(
            id: String,
            censoredToken: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil
        ) {
            self.id = id
            self.censoredToken = censoredToken
            self.createdAt = createdAt
            self.name = name
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}
