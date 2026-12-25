import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigCensoredOut: Hashable, Sendable, JSON.Coded {
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenCensored")
        public var tokenCensored: String
        @Named("endpId")
        public var endpId: String

        public init(updatedAt: String, tokenCensored: String, endpId: String) {
            self.updatedAt = updatedAt
            self.tokenCensored = tokenCensored
            self.endpId = endpId
        }
    }
}
