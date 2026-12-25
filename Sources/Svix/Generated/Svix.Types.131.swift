import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingWebhookPayloadOut: Hashable, Sendable, JSON.Coded {
        public var error: String?
        @Named("incomingWebhookUrl")
        public var incomingWebhookUrl: String?
        public var channel: String?

        public init(error: String? = nil, incomingWebhookUrl: String? = nil, channel: String? = nil) {
            self.error = error
            self.incomingWebhookUrl = incomingWebhookUrl
            self.channel = channel
        }
    }
}
