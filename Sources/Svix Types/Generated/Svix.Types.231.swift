public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudStorageConfigOut: Hashable, Sendable, JSON.Coded {
        public var bucket: String

        public init(bucket: String) {
            self.bucket = bucket
        }
    }
}
