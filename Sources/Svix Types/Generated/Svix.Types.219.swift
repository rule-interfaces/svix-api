public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAttemptEventTypeStats: Hashable, Sendable, JSON.Coded {
        public var success: UInt64
        public var failure: UInt64
        public var canceled: UInt64

        public init(success: UInt64, failure: UInt64, canceled: UInt64) {
            self.success = success
            self.failure = failure
            self.canceled = canceled
        }
    }
}
