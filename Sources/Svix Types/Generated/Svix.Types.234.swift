import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBridgeConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("eventBusName")
        public var eventBusName: String
        @Named("detailType")
        public var detailType: String
        public var region: String
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?

        public init(eventBusName: String, detailType: String, region: String, accessKeyId: String? = nil, roleArn: String? = nil, externalId: String? = nil) {
            self.eventBusName = eventBusName
            self.detailType = detailType
            self.region = region
            self.accessKeyId = accessKeyId
            self.roleArn = roleArn
            self.externalId = externalId
        }
    }
}
