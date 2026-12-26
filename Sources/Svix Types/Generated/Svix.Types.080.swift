public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickhouseConfigIn: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("tableName")
        public var tableName: String
        public var username: String?
        public var password: String?
        public var database: String?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, tableName: String, username: String? = nil, password: String? = nil, database: String? = nil) {
            self.url = url
            self.tableName = tableName
            self.username = username
            self.password = password
            self.database = database
        }
    }
}
