public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointCountOut: Hashable, Sendable, JSON.Coded {
        public var active: Int64
        public var disabled: Int64

        public init(active: Int64, disabled: Int64) {
            self.active = active
            self.disabled = disabled
        }
    }
}
