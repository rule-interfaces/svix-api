import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentModelOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var region: Svix.EnvironmentModelOut.Region
        public var name: String
        public var type: Svix.EnvironmentModelOut.TypeValue

        public init(id: String, createdAt: String, updatedAt: String, region: Svix.EnvironmentModelOut.Region, name: String, type: Svix.EnvironmentModelOut.TypeValue) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.region = region
            self.name = name
            self.type = type
        }
    }
}

extension Svix.EnvironmentModelOut {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case eu
        case us
        case au
        case ca
        case selfHosted
        case other(String)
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
        public var rawValue: String {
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
}

extension Svix.EnvironmentModelOut {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case development
        case production
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "development": .development
                case "production": .production
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .development: "development"
            case .production: "production"
            case .other(let value): value
            }
        }
    }
}
