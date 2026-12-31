public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3ConfigIn: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        public var region: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?

        public init(
            bucket: String,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            region: String? = nil,
            endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            roleArn: String? = nil,
            externalId: String? = nil
        ) {
            self.bucket = bucket
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.region = region
            self.endpointUrl = endpointUrl
            self.roleArn = roleArn
            self.externalId = externalId
        }
    }
}
