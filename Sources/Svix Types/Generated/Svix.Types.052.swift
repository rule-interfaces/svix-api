public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsSubscribeDeliveryIn: Hashable, Sendable, JSON.Coded {
        public let mode: Svix.McpEventsSubscribeDeliveryIn.Mode
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var secret: String

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, secret: String) {
            self.url = url
            self.secret = secret
            self.mode = .webhook
        }

        private init(mode: Svix.McpEventsSubscribeDeliveryIn.Mode, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, secret: String) {
            self.mode = mode
            self.url = url
            self.secret = secret
        }
    }
}

extension Svix.McpEventsSubscribeDeliveryIn.Mode {
    public var description: String { rawValue }
}

extension Svix.McpEventsSubscribeDeliveryIn {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
