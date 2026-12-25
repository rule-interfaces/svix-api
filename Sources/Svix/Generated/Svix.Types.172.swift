import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomConnectorOptions: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethod")
        public var authenticationMethod: Svix.CustomConnectorOptions.AuthenticationMethod?
        @Named("defaultUrl")
        public var defaultUrl: String?

        public init(authenticationMethod: Svix.CustomConnectorOptions.AuthenticationMethod? = nil, defaultUrl: String? = nil) {
            self.authenticationMethod = authenticationMethod
            self.defaultUrl = defaultUrl
        }
    }
}

extension Svix.CustomConnectorOptions {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case httpBearer
        case httpBasic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "HttpBearer": .httpBearer
                case "HttpBasic": .httpBasic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .httpBearer: "HttpBearer"
            case .httpBasic: "HttpBasic"
            case .other(let value): value
            }
        }
    }
}
