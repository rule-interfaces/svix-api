import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedshiftConfigIn: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        public var region: String?
        @Named("clusterIdentifier")
        public var clusterIdentifier: String?
        @Named("dbUser")
        public var dbUser: String?
        @Named("workgroupName")
        public var workgroupName: String?
        @Named("dbName")
        public var dbName: String?
        @Named("schemaName")
        public var schemaName: String?
        @Named("tableName")
        public var tableName: String?

        public init(
            accessKeyId: String? = nil,
            secretAccessKey: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            region: String? = nil,
            clusterIdentifier: String? = nil,
            dbUser: String? = nil,
            workgroupName: String? = nil,
            dbName: String? = nil,
            schemaName: String? = nil,
            tableName: String? = nil
        ) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.roleArn = roleArn
            self.externalId = externalId
            self.region = region
            self.clusterIdentifier = clusterIdentifier
            self.dbUser = dbUser
            self.workgroupName = workgroupName
            self.dbName = dbName
            self.schemaName = schemaName
            self.tableName = tableName
        }
    }
}
