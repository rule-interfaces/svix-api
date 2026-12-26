public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollingEndpointConsumerSeekOut: Hashable, Sendable, JSON.Coded {
        public var iterator: String

        public init(iterator: String) {
            self.iterator = iterator
        }
    }
}
