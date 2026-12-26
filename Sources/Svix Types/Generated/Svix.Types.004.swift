public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiTokenOut: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?

        public init(
            token: String,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil
        ) {
            self.token = token
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}
