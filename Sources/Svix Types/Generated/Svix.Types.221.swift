import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusSasAuthIn: Hashable, Sendable, JSON.Coded {
        @Named("sharedAccessKeyName")
        public var sharedAccessKeyName: String
        @Named("sharedAccessKey")
        public var sharedAccessKey: String

        public init(sharedAccessKeyName: String, sharedAccessKey: String) {
            self.sharedAccessKeyName = sharedAccessKeyName
            self.sharedAccessKey = sharedAccessKey
        }
    }
}
