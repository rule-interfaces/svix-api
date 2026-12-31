public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPollerV2PollOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.StreamPollerV2EventOut]
        public var done: Bool

        public init(data: [Svix.StreamPollerV2EventOut], done: Bool) {
            self.data = data
            self.done = done
        }
    }
}
