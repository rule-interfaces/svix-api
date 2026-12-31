public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointAttemptStats: Hashable, Sendable, JSON.Coded {
        public var success: UInt64
        public var fail: UInt64
        public var canceled: UInt64

        public init(success: UInt64, fail: UInt64, canceled: UInt64) {
            self.success = success
            self.fail = fail
            self.canceled = canceled
        }
    }
}
