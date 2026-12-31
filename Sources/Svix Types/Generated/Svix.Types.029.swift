public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAttemptStatsOut: Hashable, Sendable, JSON.Coded {
        public var byEventType: [String: Svix.AppAttemptEventTypeStats]
        public var totalSuccess: UInt64
        public var totalFailure: UInt64
        public var totalCanceled: UInt64
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            byEventType: [String: Svix.AppAttemptEventTypeStats],
            totalSuccess: UInt64,
            totalFailure: UInt64,
            totalCanceled: UInt64,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.byEventType = byEventType
            self.totalSuccess = totalSuccess
            self.totalFailure = totalFailure
            self.totalCanceled = totalCanceled
            self.since = since
            self.until = until
        }
    }
}
