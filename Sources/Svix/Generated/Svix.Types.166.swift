public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqsSimulateOut: Hashable, Sendable, JSON.Coded {
        public var messages: [Svix.SqsMessageSimulateOut]

        public init(messages: [Svix.SqsMessageSimulateOut]) {
            self.messages = messages
        }
    }
}
