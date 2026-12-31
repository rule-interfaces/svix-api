public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorIn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var transformation: String
        public var uid: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var kind: Svix.ConnectorIn.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        @Named("productType")
        public var productType: Svix.ConnectorIn.ProductType?

        public init(
            name: String,
            transformation: String,
            uid: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            kind: Svix.ConnectorIn.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil,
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
            self.featureFlagsQuery = featureFlagsQuery
            self.productType = productType
        }
    }
}

extension Svix.ConnectorIn.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Custom": .custom
            case "AgenticCommerceProtocol": .agenticCommerceProtocol
            case "CloseCRM": .closeCrm
            case "CustomerIO": .customerIo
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "Custom"
        case .agenticCommerceProtocol: "AgenticCommerceProtocol"
        case .closeCrm: "CloseCRM"
        case .customerIo: "CustomerIO"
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

extension Svix.ConnectorIn.ProductType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Dispatch": .dispatch
            case "Stream": .stream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dispatch: "Dispatch"
        case .stream: "Stream"
        case .other(let value): value
        }
    }
}

extension Svix.ConnectorIn {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case agenticCommerceProtocol
        case closeCrm
        case customerIo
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
    }
}

extension Svix.ConnectorIn {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispatch
        case stream
        case other(String)
    }
}
