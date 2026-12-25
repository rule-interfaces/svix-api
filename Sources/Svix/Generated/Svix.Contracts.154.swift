import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connector: Connector.Interface, Sendable {
        public protocol Interface {
            var options: Svix.API.Connector.Options { get }
            var simulate: Svix.API.Connector.Simulate { get }
            var oauth: Svix.API.Connector.Oauth { get }
            func get(_ query: Svix.API.Connector.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseConnectorOut
            func create(_ headers: Svix.API.Connector.Request.CreateHeaders, _ request: Svix.API.Connector.Request.Create) async throws(Svix.Failure) -> Svix.ConnectorOut
            func get(connectorId: String) async throws(Svix.Failure) -> Svix.ConnectorOut
            func replace(connectorId: String, _ request: Svix.API.Connector.Request.Replace) async throws(Svix.Failure) -> Svix.ConnectorOut
            func update(connectorId: String, _ request: Svix.API.Connector.Request.Update) async throws(Svix.Failure) -> Svix.ConnectorOut
            func delete(connectorId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Connector: HTTP.Interface {}

extension Svix.API.Connector.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/connector"
        HTTP.Query.form(Svix.API.Connector.Request.GetQueryQuery.self)
    }
}

extension Svix.API.Connector.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/connector"
        HTTP.Header.record(Svix.API.Connector.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Connector.Request.Create.self)
    }
}

extension Svix.API.Connector.GetConnectorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/connector"
        \.connectorId
    }
}

extension Svix.API.Connector.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/connector"
        \.connectorId
        HTTP.Body.json(Svix.API.Connector.Request.Replace.self)
    }
}

extension Svix.API.Connector.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/connector"
        \.connectorId
        HTTP.Body.json(Svix.API.Connector.Request.Update.self)
    }
}

extension Svix.API.Connector.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/connector"
        \.connectorId
    }
}

extension Svix.API.Connector {
    public enum Request {}
}

extension Svix.API.Connector.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Connector.Request.GetQueryQuery.Order?
        public var productType: Svix.API.Connector.Request.GetQueryQuery.ProductType?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.Connector.Request.GetQueryQuery.Order? = nil,
            productType: Svix.API.Connector.Request.GetQueryQuery.ProductType? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
            self.productType = productType
        }
    }
}

extension Svix.API.Connector.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["idempotency-key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("idempotency-key")
            public var idempotencyKey: String?

            public init(idempotencyKey: String? = nil) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension Svix.API.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var transformation: String
        public var uid: String?
        public var logo: String?
        public var description: String?
        public var kind: Svix.API.Connector.Request.Create.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("productType")
        public var productType: Svix.API.Connector.Request.Create.ProductType?

        public init(
            name: String,
            transformation: String,
            uid: String? = nil,
            logo: String? = nil,
            description: String? = nil,
            kind: Svix.API.Connector.Request.Create.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil,
            productType: Svix.API.Connector.Request.Create.ProductType? = nil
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

extension Svix.API.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var transformation: String
        public var name: String?
        public var logo: String?
        public var description: String?
        public var kind: Svix.API.Connector.Request.Replace.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(
            transformation: String,
            name: String? = nil,
            logo: String? = nil,
            description: String? = nil,
            kind: Svix.API.Connector.Request.Replace.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil
        ) {
            self.transformation = transformation
            self.name = name
            self.logo = logo
            self.description = description
            self.kind = kind
            self.instructions = instructions
            self.allowedEventTypes = allowedEventTypes
            self.featureFlags = featureFlags
        }
    }
}

extension Svix.API.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var logo: String?
        public var description: String?
        public var kind: Svix.API.Connector.Request.Update.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        public var transformation: String?
        @Named("featureFlags")
        public var featureFlags: [String]?

        public init(
            name: String? = nil,
            logo: String? = nil,
            description: String? = nil,
            kind: Svix.API.Connector.Request.Update.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            transformation: String? = nil,
            featureFlags: [String]? = nil
        ) {
            self.name = name
            self.logo = logo
            self.description = description
            self.kind = kind
            self.instructions = instructions
            self.allowedEventTypes = allowedEventTypes
            self.transformation = transformation
            self.featureFlags = featureFlags
        }
    }
}

extension Svix.API.Connector.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}

extension Svix.API.Connector.Request.GetQueryQuery {
    public enum ProductType: String, Hashable, Sendable, Form.Coded {
        case dispatch = "Dispatch"
        case stream = "Stream"
    }
}

extension Svix.API.Connector.Request.Create {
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

extension Svix.API.Connector.Request.Create {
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

extension Svix.API.Connector.Request.Replace {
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

extension Svix.API.Connector.Request.Update {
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
