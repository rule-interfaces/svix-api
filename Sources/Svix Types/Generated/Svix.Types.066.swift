public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountOut: Hashable, Sendable, JSON.Coded {
        public var count: UInt64
        public var approximated: Bool

        public init(count: UInt64, approximated: Bool) {
            self.count = count
            self.approximated = approximated
        }
    }
}
