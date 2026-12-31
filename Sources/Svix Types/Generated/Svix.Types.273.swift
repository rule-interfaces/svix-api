public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnsMessageSimulateOut: Hashable, Sendable, JSON.Coded {
        public var payload: String
        public var subject: String?

        public init(payload: String, subject: String? = nil) {
            self.payload = payload
            self.subject = subject
        }
    }
}
