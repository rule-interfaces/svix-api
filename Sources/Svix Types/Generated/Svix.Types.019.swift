public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentModelOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var region: Svix.EnvironmentModelOut.Region
        public var name: String
        public var type: Svix.EnvironmentModelOut.TypeValue

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            region: Svix.EnvironmentModelOut.Region,
            name: String,
            type: Svix.EnvironmentModelOut.TypeValue
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.region = region
            self.name = name
            self.type = type
        }
    }
}

extension Svix.EnvironmentModelOut.Region {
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

extension Svix.EnvironmentModelOut.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Svix.EnvironmentModelOut {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case au
        case ca
        case selfHosted
        case other(String)
    }
}

extension Svix.EnvironmentModelOut {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case production
        case other(String)
    }
}
