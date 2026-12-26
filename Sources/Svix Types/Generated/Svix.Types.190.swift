import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaConfig: Hashable, Sendable, JSON.Coded {
        public var secret: String
        @Named("verifyToken")
        public var verifyToken: String

        public init(secret: String, verifyToken: String) {
            self.secret = secret
            self.verifyToken = verifyToken
        }
    }
}
