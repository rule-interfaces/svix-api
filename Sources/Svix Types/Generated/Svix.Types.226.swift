public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureBlobStorageConfigOut: Hashable, Sendable, JSON.Coded {
        public var container: String
        public var account: String

        public init(container: String, account: String) {
            self.container = container
            self.account = account
        }
    }
}
