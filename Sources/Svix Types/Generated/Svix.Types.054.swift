public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsUnsubscribeDeliveryIn: Hashable, Sendable, JSON.Coded {
        public let mode: Svix.McpEventsUnsubscribeDeliveryIn.Mode
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
            self.mode = .webhook
        }

        private init(mode: Svix.McpEventsUnsubscribeDeliveryIn.Mode, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.mode = mode
            self.url = url
        }
    }
}

extension Svix.McpEventsUnsubscribeDeliveryIn.Mode {
    public var description: String { rawValue }
}

extension Svix.McpEventsUnsubscribeDeliveryIn {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
