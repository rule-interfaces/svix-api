import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureBlobStorageConfigPatch: Hashable, Sendable, JSON.Coded {
        public var container: String?
        public var account: String?
        @Named("accessKey")
        public var accessKey: String?

        public init(container: String? = nil, account: String? = nil, accessKey: String? = nil) {
            self.container = container
            self.account = account
            self.accessKey = accessKey
        }
    }
}
