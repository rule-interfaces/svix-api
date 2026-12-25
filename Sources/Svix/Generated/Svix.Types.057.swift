public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsUnsubscribeDeliveryIn: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var url: String

        public init(mode: String, url: String) {
            self.mode = mode
            self.url = url
        }
    }
}
