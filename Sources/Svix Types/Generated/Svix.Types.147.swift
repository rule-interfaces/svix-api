public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinkSecretOut: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}
