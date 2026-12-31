public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollingEndpointOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.PollingEndpointMessageOut]
        public var iterator: String
        public var done: Bool

        public init(data: [Svix.PollingEndpointMessageOut], iterator: String, done: Bool) {
            self.data = data
            self.iterator = iterator
            self.done = done
        }
    }
}
