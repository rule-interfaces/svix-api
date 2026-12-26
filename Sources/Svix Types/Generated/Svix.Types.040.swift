import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSecretRotateIn: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: UInt32?

        public init(key: String? = nil, gracePeriodSeconds: UInt32? = nil) {
            self.key = key
            self.gracePeriodSeconds = gracePeriodSeconds
        }
    }
}
