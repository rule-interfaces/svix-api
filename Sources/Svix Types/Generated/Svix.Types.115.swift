import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedshiftConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("externalId")
        public var externalId: String?
        public var region: String?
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
            dbName: String? = nil,
            schemaName: String? = nil,
            tableName: String? = nil
        ) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.roleArn = roleArn
            self.externalId = externalId
            self.region = region
            self.dbName = dbName
            self.schemaName = schemaName
            self.tableName = tableName
        }
    }
}
