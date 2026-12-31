import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresConfigIn: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("tableName")
        public var tableName: String
        public var password: String?
        @Named("sslRootCert")
        public var sslRootCert: String?

        public init(url: String, tableName: String, password: String? = nil, sslRootCert: String? = nil) {
            self.url = url
            self.tableName = tableName
            self.password = password
            self.sslRootCert = sslRootCert
        }
    }
}
