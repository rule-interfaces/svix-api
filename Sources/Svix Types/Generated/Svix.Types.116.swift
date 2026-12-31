import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresConfigPatch: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var password: String?
        @Named("tableName")
        public var tableName: String?
        @Named("sslRootCert")
        public var sslRootCert: String?

        public init(url: String? = nil, password: String? = nil, tableName: String? = nil, sslRootCert: String? = nil) {
            self.url = url
            self.password = password
            self.tableName = tableName
            self.sslRootCert = sslRootCert
        }
    }
}
