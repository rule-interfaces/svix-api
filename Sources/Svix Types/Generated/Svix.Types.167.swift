import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthPayloadOut: Hashable, Sendable, JSON.Coded {
        @Named("accessToken")
        public var accessToken: String?
        @Named("refreshToken")
        public var refreshToken: String?
        public var error: String?

        public init(accessToken: String? = nil, refreshToken: String? = nil, error: String? = nil) {
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.error = error
        }
    }
}
