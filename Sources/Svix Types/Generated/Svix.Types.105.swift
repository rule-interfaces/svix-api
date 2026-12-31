public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3ConfigPatch: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        public var region: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            bucket: String? = nil,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            region: String? = nil,
            endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.bucket = bucket
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.roleArn = roleArn
            self.externalId = externalId
            self.region = region
            self.endpointUrl = endpointUrl
        }
    }
}
