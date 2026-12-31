public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickhouseConfigOut: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var username: String
        public var database: String
        @Named("tableName")
        public var tableName: String

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, username: String, database: String, tableName: String) {
            self.url = url
            self.username = username
            self.database = database
            self.tableName = tableName
        }
    }
}
