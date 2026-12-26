import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeConfigIn: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentifier")
        public var accountIdentifier: String
        @Named("userId")
        public var userId: String
        @Named("privateKey")
        public var privateKey: String?
        @Named("dbName")
        public var dbName: String?
        @Named("schemaName")
        public var schemaName: String?
        @Named("tableName")
        public var tableName: String?

        public init(accountIdentifier: String, userId: String, privateKey: String? = nil, dbName: String? = nil, schemaName: String? = nil, tableName: String? = nil) {
            self.accountIdentifier = accountIdentifier
            self.userId = userId
            self.privateKey = privateKey
            self.dbName = dbName
            self.schemaName = schemaName
            self.tableName = tableName
        }
    }
}
