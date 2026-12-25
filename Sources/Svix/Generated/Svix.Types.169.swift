public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostHogSimulateOut: Hashable, Sendable, JSON.Coded {
        public var batch: [Svix.PostHogSimulatedEvent]

        public init(batch: [Svix.PostHogSimulatedEvent]) {
            self.batch = batch
        }
    }
}
