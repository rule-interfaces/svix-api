public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.EventOut]
        public var iterator: String
        public var done: Bool

        public init(data: [Svix.EventOut], iterator: String, done: Bool) {
            self.data = data
            self.iterator = iterator
            self.done = done
        }
    }
}
