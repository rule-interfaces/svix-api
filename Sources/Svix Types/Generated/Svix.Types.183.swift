import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdobeSignConfig: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String

        public init(clientId: String) {
            self.clientId = clientId
        }
    }
}
