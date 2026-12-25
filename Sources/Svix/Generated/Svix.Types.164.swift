public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueuePayloadsSimulateOut: Hashable, Sendable, JSON.Coded {
        public var payloads: [String]

        public init(payloads: [String]) {
            self.payloads = payloads
        }
    }
}
