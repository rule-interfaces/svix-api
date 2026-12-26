public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneTimeTokenOut: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var capabilities: [String]

        public init(token: String, capabilities: [String]) {
            self.token = token
            self.capabilities = capabilities
        }
    }
}
