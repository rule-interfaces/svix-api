public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectStorageSimulateOut: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var blob: String

        public init(key: String, blob: String) {
            self.key = key
            self.blob = blob
        }
    }
}
