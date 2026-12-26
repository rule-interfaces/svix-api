import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresConfigOut: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("tableName")
        public var tableName: String
        @Named("sslRootCert")
        public var sslRootCert: String?

        public init(url: String, tableName: String, sslRootCert: String? = nil) {
            self.url = url
            self.tableName = tableName
            self.sslRootCert = sslRootCert
        }
    }
}
