public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageEventsOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.MessageOut]
        public var iterator: String
        public var done: Bool

        public init(data: [Svix.MessageOut], iterator: String, done: Bool) {
            self.data = data
            self.iterator = iterator
            self.done = done
        }
    }
}
