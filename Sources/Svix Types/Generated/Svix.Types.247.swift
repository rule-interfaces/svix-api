public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpSimulateOut: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var headers: [String: String]
        public var body: String
        public var cancel: Bool

        public init(method: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, headers: [String: String], body: String, cancel: Bool) {
            self.method = method
            self.url = url
            self.headers = headers
            self.body = body
            self.cancel = cancel
        }
    }
}
