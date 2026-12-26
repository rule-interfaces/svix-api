public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PollerV2PollOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.PollerV2MessageOut]
        public var done: Bool

        public init(data: [Svix.PollerV2MessageOut], done: Bool) {
            self.data = data
            self.done = done
        }
    }
}
