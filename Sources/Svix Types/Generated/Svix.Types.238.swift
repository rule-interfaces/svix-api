public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostHogConfigOut: Hashable, Sendable, JSON.Coded {
        public var domain: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(domain: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.domain = domain
        }
    }
}
