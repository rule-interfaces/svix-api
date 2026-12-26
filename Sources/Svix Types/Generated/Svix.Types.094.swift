public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationTransformationOut: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var code: String?

        public init(enabled: Bool, code: String? = nil) {
            self.enabled = enabled
            self.code = code
        }
    }
}
