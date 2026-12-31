import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBridgeConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("eventBusName")
        public var eventBusName: String?
        @Named("detailType")
        public var detailType: String?
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        public var region: String?

        public init(
            eventBusName: String? = nil,
            detailType: String? = nil,
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            region: String? = nil
        ) {
            self.eventBusName = eventBusName
            self.detailType = detailType
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.roleArn = roleArn
            self.externalId = externalId
            self.region = region
        }
    }
}
