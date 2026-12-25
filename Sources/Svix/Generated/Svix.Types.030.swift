import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("orgId")
        public var orgId: String
        public var kind: Svix.ConnectorOut.Kind
        public var name: String
        public var description: String
        public var instructions: String
        public var transformation: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("transformationUpdatedAt")
        public var transformationUpdatedAt: String
        @Named("productType")
        public var productType: Svix.ConnectorOut.ProductType
        public var uid: String?
        public var logo: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(
            id: String,
            orgId: String,
            kind: Svix.ConnectorOut.Kind,
            name: String,
            description: String,
            instructions: String,
            transformation: String,
            createdAt: String,
            updatedAt: String,
            transformationUpdatedAt: String,
            productType: Svix.ConnectorOut.ProductType,
            uid: String? = nil,
            logo: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil
        ) {
            self.id = id
            self.orgId = orgId
            self.kind = kind
            self.name = name
            self.description = description
            self.instructions = instructions
            self.transformation = transformation
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.transformationUpdatedAt = transformationUpdatedAt
            self.productType = productType
            self.uid = uid
            self.logo = logo
            self.allowedEventTypes = allowedEventTypes
            self.featureFlags = featureFlags
        }
    }
}

extension Svix.ConnectorOut {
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

extension Svix.ConnectorOut {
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
