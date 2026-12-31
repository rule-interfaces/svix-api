public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudStorageConfigIn: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var credentials: String

        public init(bucket: String, credentials: String) {
            self.bucket = bucket
            self.credentials = credentials
        }
    }
}
