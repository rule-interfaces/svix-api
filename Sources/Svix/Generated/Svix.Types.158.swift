import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointAttemptStatisticsData: Hashable, Sendable, JSON.Coded {
        @Named("successCount")
        public var successCount: [Int64]?
        @Named("failureCount")
        public var failureCount: [Int64]?

        public init(successCount: [Int64]? = nil, failureCount: [Int64]? = nil) {
            self.successCount = successCount
            self.failureCount = failureCount
        }
    }
}
