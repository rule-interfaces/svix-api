public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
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
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("transformationUpdatedAt")
        public var transformationUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("productType")
        public var productType: Svix.ConnectorOut.ProductType
        public var uid: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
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
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            transformationUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            productType: Svix.ConnectorOut.ProductType,
            uid: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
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

extension Svix.ConnectorOut.Kind {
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

extension Svix.ConnectorOut.ProductType {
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

extension Svix.ConnectorOut {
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

extension Svix.ConnectorOut {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispatch
        case stream
        case other(String)
    }
}
