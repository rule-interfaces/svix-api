import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusSasAuthOut: Hashable, Sendable, JSON.Coded {
        @Named("sharedAccessKeyName")
        public var sharedAccessKeyName: String

        public init(sharedAccessKeyName: String) {
            self.sharedAccessKeyName = sharedAccessKeyName
        }
    }
}
