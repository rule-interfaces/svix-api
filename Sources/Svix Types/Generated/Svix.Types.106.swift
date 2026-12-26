public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqsConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("queueUrl")
        public var queueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var region: String?
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            queueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            region: String? = nil,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.queueUrl = queueUrl
            self.region = region
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.roleArn = roleArn
            self.externalId = externalId
            self.endpointUrl = endpointUrl
        }
    }
}
