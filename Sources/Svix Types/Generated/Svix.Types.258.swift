public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomConnectorOptions: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethod")
        public var authenticationMethod: Svix.CustomConnectorOptions.AuthenticationMethod?
        @Named("defaultUrl")
        public var defaultUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(authenticationMethod: Svix.CustomConnectorOptions.AuthenticationMethod? = nil, defaultUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.authenticationMethod = authenticationMethod
            self.defaultUrl = defaultUrl
        }
    }
}

extension Svix.CustomConnectorOptions.AuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HttpBearer": .httpBearer
            case "HttpBasic": .httpBasic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpBearer: "HttpBearer"
        case .httpBasic: "HttpBasic"
        case .other(let value): value
        }
    }
}

extension Svix.CustomConnectorOptions {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpBearer
        case httpBasic
        case other(String)
    }
}
