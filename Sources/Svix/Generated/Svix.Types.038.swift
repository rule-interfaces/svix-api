public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointServerCaOut: Hashable, Sendable, JSON.Coded {
        public var cert: String?

        public init(cert: String? = nil) {
            self.cert = cert
        }
    }
}
