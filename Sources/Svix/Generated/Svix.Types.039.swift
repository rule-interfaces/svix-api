public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointMtlsOut: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var config: JSON?

        public init(enabled: Bool, config: JSON? = nil) {
            self.enabled = enabled
            self.config = config
        }
    }
}
