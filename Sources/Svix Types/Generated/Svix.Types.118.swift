public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostHogConfigPatch: Hashable, Sendable, JSON.Coded {
        public var domain: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("projectToken")
        public var projectToken: String?

        public init(domain: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, projectToken: String? = nil) {
            self.domain = domain
            self.projectToken = projectToken
        }
    }
}
