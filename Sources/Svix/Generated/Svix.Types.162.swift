import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelSimulateOut: Hashable, Sendable, JSON.Coded {
        public var spans: [Svix.OtelSpanSimulateOut]
        public var scope: Svix.OtelScopeSimulateOut?
        @Named("serviceName")
        public var serviceName: String?

        public init(spans: [Svix.OtelSpanSimulateOut], scope: Svix.OtelScopeSimulateOut? = nil, serviceName: String? = nil) {
            self.spans = spans
            self.scope = scope
            self.serviceName = serviceName
        }
    }
}
