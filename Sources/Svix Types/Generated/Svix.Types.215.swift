public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMemberOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: String
        @Named("fullName")
        public var fullName: String
        public var role: Svix.OrganizationMemberOut.Role
        public var environments: [String: Svix.OrganizationMemberOut.Environments]
        @Named("mfaEnabled")
        public var mfaEnabled: Bool

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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

extension Svix.OrganizationMemberOut.Role {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Svix.OrganizationMemberOut.Environments {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Svix.OrganizationMemberOut {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case supportAgent
        case noAccess
        case other(String)
    }
}

extension Svix.OrganizationMemberOut {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case supportAgent
        case noAccess
        case other(String)
    }
}
