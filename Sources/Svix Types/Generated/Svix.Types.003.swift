import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhoamiOut: Hashable, Sendable, JSON.Coded {
        @Named("permissionSource")
        public var permissionSource: Svix.WhoamiOut.PermissionSource
        @Named("envId")
        public var envId: String?
        @Named("appId")
        public var appId: String?
        @Named("orgGroupId")
        public var orgGroupId: String?
        @Named("streamAppId")
        public var streamAppId: String?
        @Named("sessionId")
        public var sessionId: String?

        public init(permissionSource: Svix.WhoamiOut.PermissionSource, envId: String? = nil, appId: String? = nil, orgGroupId: String? = nil, streamAppId: String? = nil, sessionId: String? = nil) {
            self.permissionSource = permissionSource
            self.envId = envId
            self.appId = appId
            self.orgGroupId = orgGroupId
            self.streamAppId = streamAppId
            self.sessionId = sessionId
        }
    }
}

extension Svix.WhoamiOut.PermissionSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OidcJwt": .oidcJwt
            case "SvixJwt": .svixJwt
            case "RegionalAuthToken": .regionalAuthToken
            case "GlobalAuthToken": .globalAuthToken
            case "McpToken": .mcpToken
            case "Unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidcJwt: "OidcJwt"
        case .svixJwt: "SvixJwt"
        case .regionalAuthToken: "RegionalAuthToken"
        case .globalAuthToken: "GlobalAuthToken"
        case .mcpToken: "McpToken"
        case .unknown: "Unknown"
        case .other(let value): value
        }
    }
}

extension Svix.WhoamiOut {
    public enum PermissionSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidcJwt
        case svixJwt
        case regionalAuthToken
        case globalAuthToken
        case mcpToken
        case unknown
        case other(String)
    }
}
