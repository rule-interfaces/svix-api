import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsUnsubscribeOut: Hashable, Sendable, JSON.Coded {
        @Named("terminatedDelivered")
        public var terminatedDelivered: Bool?

        public init(terminatedDelivered: Bool? = nil) {
            self.terminatedDelivered = terminatedDelivered
        }
    }
}
