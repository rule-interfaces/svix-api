public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAttemptStatsOut: Hashable, Sendable, JSON.Coded {
        public var byEventType: [String: Svix.AppAttemptEventTypeStats]
        public var totalSuccess: Int64
        public var totalFailure: Int64
        public var totalCanceled: Int64
        public var since: String
        public var until: String

        public init(byEventType: [String: Svix.AppAttemptEventTypeStats], totalSuccess: Int64, totalFailure: Int64, totalCanceled: Int64, since: String, until: String) {
            self.byEventType = byEventType
            self.totalSuccess = totalSuccess
            self.totalFailure = totalFailure
            self.totalCanceled = totalCanceled
            self.since = since
            self.until = until
        }
    }
}
