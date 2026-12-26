import Coder_Macros
public import JSON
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

        public init(topicArn: String, region: String, accessKeyId: String? = nil, roleArn: String? = nil, externalId: String? = nil) {
            self.topicArn = topicArn
            self.region = region
            self.accessKeyId = accessKeyId
            self.roleArn = roleArn
            self.externalId = externalId
        }
    }
}
