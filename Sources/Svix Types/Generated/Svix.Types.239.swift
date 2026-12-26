public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentSinkConfigOut: Hashable, Sendable, JSON.Coded {
        public var host: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(host: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.host = host
        }
    }
}
