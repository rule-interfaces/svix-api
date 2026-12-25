public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestEventsOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.EventOut]

        public init(data: [Svix.EventOut]) {
            self.data = data
        }
    }
}
