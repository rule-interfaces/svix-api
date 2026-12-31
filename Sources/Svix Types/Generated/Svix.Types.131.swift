import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryScheduleInOut: Hashable, Sendable, JSON.Coded {
        @Named("retrySchedule")
        public var retrySchedule: [Svix.Duration]?

        public init(retrySchedule: [Svix.Duration]? = nil) {
            self.retrySchedule = retrySchedule
        }
    }
}
