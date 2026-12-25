import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMemberOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var email: String
        @Named("fullName")
        public var fullName: String
        public var role: Svix.OrganizationMemberOut.Role
        public var environments: [String: Svix.OrganizationMemberOut.Environments]
        @Named("mfaEnabled")
        public var mfaEnabled: Bool

        public init(
            id: String,
            createdAt: String,
            updatedAt: String,
            email: String,
            fullName: String,
            role: Svix.OrganizationMemberOut.Role,
            environments: [String: Svix.OrganizationMemberOut.Environments],
            mfaEnabled: Bool
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.email = email
            self.fullName = fullName
            self.role = role
            self.environments = environments
            self.mfaEnabled = mfaEnabled
        }
    }
}

extension Svix.OrganizationMemberOut {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case admin
        case member
        case viewer
        case supportAgent
        case noAccess
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "admin": .admin
                case "member": .member
                case "viewer": .viewer
                case "support-agent": .supportAgent
                case "no-access": .noAccess
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .admin: "admin"
            case .member: "member"
            case .viewer: "viewer"
            case .supportAgent: "support-agent"
            case .noAccess: "no-access"
            case .other(let value): value
            }
        }
    }
}

extension Svix.OrganizationMemberOut {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case admin
        case member
        case viewer
        case supportAgent
        case noAccess
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "admin": .admin
                case "member": .member
                case "viewer": .viewer
                case "support-agent": .supportAgent
                case "no-access": .noAccess
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .admin: "admin"
            case .member: "member"
            case .viewer: "viewer"
            case .supportAgent: "support-agent"
            case .noAccess: "no-access"
            case .other(let value): value
            }
        }
    }
}
