import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOAuthClientOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientName")
        public var clientName: String
        @Named("redirectUris")
        public var redirectUris: [String]
        @Named("clientUri")
        public var clientUri: String?

        public init(id: String, clientName: String, redirectUris: [String], clientUri: String? = nil) {
            self.id = id
            self.clientName = clientName
            self.redirectUris = redirectUris
            self.clientUri = clientUri
        }
    }
}
