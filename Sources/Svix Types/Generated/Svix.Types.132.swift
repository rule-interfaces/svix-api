public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        public var secs: UInt64
        public var nanos: UInt32

        public init(secs: UInt64, nanos: UInt32) {
            self.secs = secs
            self.nanos = nanos
        }
    }
}
