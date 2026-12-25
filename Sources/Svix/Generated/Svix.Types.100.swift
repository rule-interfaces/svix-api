import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorIn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var transformation: String
        public var uid: String?
        public var logo: String?
        public var description: String?
        public var kind: Svix.ConnectorIn.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("productType")
        public var productType: Svix.ConnectorIn.ProductType?

        public init(
            name: String,
            transformation: String,
            uid: String? = nil,
            logo: String? = nil,
            description: String? = nil,
            kind: Svix.ConnectorIn.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil,
            productType: Svix.ConnectorIn.ProductType? = nil
        ) {
            self.name = name
            self.transformation = transformation
            self.uid = uid
            self.logo = logo
            self.description = description
            self.kind = kind
            self.instructions = instructions
            self.allowedEventTypes = allowedEventTypes
            self.featureFlags = featureFlags
            self.productType = productType
        }
    }
}

extension Svix.ConnectorIn {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case custom
        case agenticCommerceProtocol
        case closeCRM
        case customerIO
        case datadogTracing
        case discord
        case grafanaCloudTracing
        case hubspot
        case inngest
        case loops
        case newRelicTracing
        case otel
        case resend
        case salesforce
        case segment
        case sendgrid
        case slack
        case teams
        case triggerDev
        case windmill
        case zapier
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "Custom": .custom
                case "AgenticCommerceProtocol": .agenticCommerceProtocol
                case "CloseCRM": .closeCRM
                case "CustomerIO": .customerIO
                case "DatadogTracing": .datadogTracing
                case "Discord": .discord
                case "GrafanaCloudTracing": .grafanaCloudTracing
                case "Hubspot": .hubspot
                case "Inngest": .inngest
                case "Loops": .loops
                case "NewRelicTracing": .newRelicTracing
                case "Otel": .otel
                case "Resend": .resend
                case "Salesforce": .salesforce
                case "Segment": .segment
                case "Sendgrid": .sendgrid
                case "Slack": .slack
                case "Teams": .teams
                case "TriggerDev": .triggerDev
                case "Windmill": .windmill
                case "Zapier": .zapier
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .custom: "Custom"
            case .agenticCommerceProtocol: "AgenticCommerceProtocol"
            case .closeCRM: "CloseCRM"
            case .customerIO: "CustomerIO"
            case .datadogTracing: "DatadogTracing"
            case .discord: "Discord"
            case .grafanaCloudTracing: "GrafanaCloudTracing"
            case .hubspot: "Hubspot"
            case .inngest: "Inngest"
            case .loops: "Loops"
            case .newRelicTracing: "NewRelicTracing"
            case .otel: "Otel"
            case .resend: "Resend"
            case .salesforce: "Salesforce"
            case .segment: "Segment"
            case .sendgrid: "Sendgrid"
            case .slack: "Slack"
            case .teams: "Teams"
            case .triggerDev: "TriggerDev"
            case .windmill: "Windmill"
            case .zapier: "Zapier"
            case .other(let value): value
            }
        }
    }
}

extension Svix.ConnectorIn {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case dispatch
        case stream
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "Dispatch": .dispatch
                case "Stream": .stream
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .dispatch: "Dispatch"
            case .stream: "Stream"
            case .other(let value): value
            }
        }
    }
}
