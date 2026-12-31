public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnsConfigIn: Hashable, Sendable, JSON.Coded {
        @Named("topicArn")
        public var topicArn: String
        public var region: String?
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?

        public init(
            topicArn: String,
            region: String? = nil,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            roleArn: String? = nil,
            externalId: String? = nil
        ) {
            self.topicArn = topicArn
            self.region = region
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.endpointUrl = endpointUrl
            self.roleArn = roleArn
            self.externalId = externalId
        }
    }
}
