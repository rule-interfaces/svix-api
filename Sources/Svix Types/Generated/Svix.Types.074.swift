public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelTracingConfigIn: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var headers: [String: String]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, headers: [String: String]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}
