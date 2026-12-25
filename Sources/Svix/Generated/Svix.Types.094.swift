public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duration: Hashable, Sendable, JSON.Coded {
        public var secs: Int64
        public var nanos: Int64

        public init(secs: Int64, nanos: Int64) {
            self.secs = secs
            self.nanos = nanos
        }
    }
}
