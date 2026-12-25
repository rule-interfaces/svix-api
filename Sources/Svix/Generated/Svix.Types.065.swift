public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageRawPayloadOut: Hashable, Sendable, JSON.Coded {
        public var payload: String

        public init(payload: String) {
            self.payload = payload
        }
    }
}
