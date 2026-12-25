import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOAuthConsentOut: Hashable, Sendable, JSON.Coded {
        @Named("redirectTo")
        public var redirectTo: String

        public init(redirectTo: String) {
            self.redirectTo = redirectTo
        }
    }
}
