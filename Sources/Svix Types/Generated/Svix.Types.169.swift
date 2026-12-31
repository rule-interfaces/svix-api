public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingWebhookPayloadOut: Hashable, Sendable, JSON.Coded {
        public var error: String?
        @Named("incomingWebhookUrl")
        public var incomingWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var channel: String?

        public init(error: String? = nil, incomingWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, channel: String? = nil) {
            self.error = error
            self.incomingWebhookUrl = incomingWebhookUrl
            self.channel = channel
        }
    }
}
