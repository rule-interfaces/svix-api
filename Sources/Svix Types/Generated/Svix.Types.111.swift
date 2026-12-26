import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("privateKey")
        public var privateKey: String?
        @Named("accountIdentifier")
        public var accountIdentifier: String?
        @Named("userId")
        public var userId: String?
        @Named("dbName")
        public var dbName: String?
        @Named("schemaName")
        public var schemaName: String?
        @Named("tableName")
        public var tableName: String?

        public init(privateKey: String? = nil, accountIdentifier: String? = nil, userId: String? = nil, dbName: String? = nil, schemaName: String? = nil, tableName: String? = nil) {
            self.privateKey = privateKey
            self.accountIdentifier = accountIdentifier
            self.userId = userId
            self.dbName = dbName
            self.schemaName = schemaName
            self.tableName = tableName
        }
    }
}
