public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOauthOut: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var config: Svix.EndpointOauthConfigOut?

        public init(enabled: Bool, config: Svix.EndpointOauthConfigOut? = nil) {
            self.enabled = enabled
            self.config = config
        }
    }
}
