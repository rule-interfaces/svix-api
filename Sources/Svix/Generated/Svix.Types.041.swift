public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointAttemptStats: Hashable, Sendable, JSON.Coded {
        public var success: Int64
        public var fail: Int64
        public var canceled: Int64

        public init(success: Int64, fail: Int64, canceled: Int64) {
            self.success = success
            self.fail = fail
            self.canceled = canceled
        }
    }
}
