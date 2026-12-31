public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnsConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("topicArn")
        public var topicArn: String
        public var region: String
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(topicArn: String, region: String, accessKeyId: String? = nil, roleArn: String? = nil, externalId: String? = nil, endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.topicArn = topicArn
            self.region = region
            self.accessKeyId = accessKeyId
            self.roleArn = roleArn
            self.externalId = externalId
            self.endpointUrl = endpointUrl
        }
    }
}
