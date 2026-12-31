public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentSinkConfigPatch: Hashable, Sendable, JSON.Coded {
        public var host: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("writeKey")
        public var writeKey: String?

        public init(host: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, writeKey: String? = nil) {
            self.host = host
            self.writeKey = writeKey
        }
    }
}
