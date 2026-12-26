import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusMessageSimulateOut: Hashable, Sendable, JSON.Coded {
        public var payload: String
        @Named("sessionId")
        public var sessionId: String?
        @Named("messageId")
        public var messageId: String?

        public init(payload: String, sessionId: String? = nil, messageId: String? = nil) {
            self.payload = payload
            self.sessionId = sessionId
            self.messageId = messageId
        }
    }
}
