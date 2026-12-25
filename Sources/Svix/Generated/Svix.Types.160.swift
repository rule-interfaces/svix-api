public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPollerV2EventOut: Hashable, Sendable, JSON.Coded {
        public var offset: Int64
        public var event: Svix.EventOut

        public init(offset: Int64, event: Svix.EventOut) {
            self.offset = offset
            self.event = event
        }
    }
}
