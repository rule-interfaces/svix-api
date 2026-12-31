import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedshiftConfigOut: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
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
            region: String,
            accessKeyId: String? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            clusterIdentifier: String? = nil,
            dbUser: String? = nil,
            workgroupName: String? = nil,
            dbName: String? = nil,
            schemaName: String? = nil,
            tableName: String? = nil
        ) {
            self.region = region
            self.accessKeyId = accessKeyId
            self.roleArn = roleArn
            self.externalId = externalId
            self.clusterIdentifier = clusterIdentifier
            self.dbUser = dbUser
            self.workgroupName = workgroupName
            self.dbName = dbName
            self.schemaName = schemaName
            self.tableName = tableName
        }
    }
}
