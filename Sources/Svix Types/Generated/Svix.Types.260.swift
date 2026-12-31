public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentSimulateOut: Hashable, Sendable, JSON.Coded {
        public var batch: [JSON]
        public var context: JSON?

        public init(batch: [JSON], context: JSON? = nil) {
            self.batch = batch
            self.context = context
        }
    }
}
