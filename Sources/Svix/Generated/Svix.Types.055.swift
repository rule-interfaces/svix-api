public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsSubscribeDeliveryIn: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var url: String
        public var secret: String

        public init(mode: String, url: String, secret: String) {
            self.mode = mode
            self.url = url
            self.secret = secret
        }
    }
}
