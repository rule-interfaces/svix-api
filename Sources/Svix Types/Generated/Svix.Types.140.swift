public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointCountOut: Hashable, Sendable, JSON.Coded {
        public var active: UInt64
        public var disabled: UInt64

        public init(active: UInt64, disabled: UInt64) {
            self.active = active
            self.disabled = disabled
        }
    }
}
