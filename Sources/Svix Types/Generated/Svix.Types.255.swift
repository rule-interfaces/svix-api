public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnsSimulateOut: Hashable, Sendable, JSON.Coded {
        public var messages: [Svix.SnsMessageSimulateOut]

        public init(messages: [Svix.SnsMessageSimulateOut]) {
            self.messages = messages
        }
    }
}
