public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAttemptEventTypeStats: Hashable, Sendable, JSON.Coded {
        public var success: Int64
        public var failure: Int64
        public var canceled: Int64

        public init(success: Int64, failure: Int64, canceled: Int64) {
            self.success = success
            self.failure = failure
            self.canceled = canceled
        }
    }
}
