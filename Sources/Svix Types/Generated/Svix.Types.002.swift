public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppPortalAccessOut: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var token: String

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, token: String) {
            self.url = url
            self.token = token
        }
    }
}
