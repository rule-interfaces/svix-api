public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDomainOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domain: String
        public var type: Svix.CustomDomainOut.TypeValue
        @Named("cnameTarget")
        public var cnameTarget: String
        public var status: Svix.CustomDomainOut.Status
        public var region: Svix.CustomDomainOut.Region?
        @Named("txtRecord")
        public var txtRecord: Svix.CustomDomainTxtRecord?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domain: String,
            type: Svix.CustomDomainOut.TypeValue,
            cnameTarget: String,
            status: Svix.CustomDomainOut.Status,
            region: Svix.CustomDomainOut.Region? = nil,
            txtRecord: Svix.CustomDomainTxtRecord? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.domain = domain
            self.type = type
            self.cnameTarget = cnameTarget
            self.status = status
            self.region = region
            self.txtRecord = txtRecord
        }
    }
}

extension Svix.CustomDomainOut.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app-portal": .appPortal
            case "event-catalog": .eventCatalog
            case "ingest": .ingest
            case "mcp": .mcp
            case "polling-endpoint": .pollingEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appPortal: "app-portal"
        case .eventCatalog: "event-catalog"
        case .ingest: "ingest"
        case .mcp: "mcp"
        case .pollingEndpoint: "polling-endpoint"
        case .other(let value): value
        }
    }
}

extension Svix.CustomDomainOut.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            case "au": .au
            case "ca": .ca
            case "self-hosted": .selfHosted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .au: "au"
        case .ca: "ca"
        case .selfHosted: "self-hosted"
        case .other(let value): value
        }
    }
}

extension Svix.CustomDomainOut.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns-pending": .dnsPending
            case "certificate-pending": .certificatePending
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dnsPending: "dns-pending"
        case .certificatePending: "certificate-pending"
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Svix.CustomDomainOut {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPortal
        case eventCatalog
        case ingest
        case mcp
        case pollingEndpoint
        case other(String)
    }
}

extension Svix.CustomDomainOut {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case au
        case ca
        case selfHosted
        case other(String)
    }
}

extension Svix.CustomDomainOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dnsPending
        case certificatePending
        case active
        case disabled
        case other(String)
    }
}
