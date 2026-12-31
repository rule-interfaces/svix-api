public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Svix_Types

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connector: Connector.Interface, Sendable {
        public protocol Interface {
            var options: SvixContracts2.Connector.Options { get }
            var simulate: SvixContracts2.Connector.Simulate { get }
            var oauth: SvixContracts2.Connector.Oauth { get }
            func get(_ query: SvixContracts2.Connector.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseConnectorOut
            func create(_ headers: SvixContracts2.Connector.Request.CreateHeaders, _ request: SvixContracts2.Connector.Request.Create) async throws(Svix.Failure) -> Svix.ConnectorOut
            func get(connectorId: String) async throws(Svix.Failure) -> Svix.ConnectorOut
            func replace(connectorId: String, _ request: SvixContracts2.Connector.Request.Replace) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ConnectorOut>
            func update(connectorId: String, _ request: SvixContracts2.Connector.Request.Update) async throws(Svix.Failure) -> Svix.ConnectorOut
            func delete(connectorId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Connector: HTTP.Interface {}

extension SvixContracts2.Connector.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/connector"
        HTTP.Query.form(SvixContracts2.Connector.Request.GetQuery.self)
    }
}

extension SvixContracts2.Connector.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/connector"
        HTTP.Header.record(SvixContracts2.Connector.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Connector.Request.Create.self)
    }
}

extension SvixContracts2.Connector.GetConnectorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/connector"
        \.connectorId
    }
}

extension SvixContracts2.Connector.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/connector"
        \.connectorId
        HTTP.Body.json(SvixContracts2.Connector.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.ConnectorOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.ConnectorOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.Connector.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/connector"
        \.connectorId
        HTTP.Body.json(SvixContracts2.Connector.Request.Update.self)
    }
}

extension SvixContracts2.Connector.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/connector"
        \.connectorId
    }
}

extension SvixContracts2.Connector {
    public enum Request {}
}

extension SvixContracts2.Connector.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Connector.Request.GetQuery.Order?
        public var productType: SvixContracts2.Connector.Request.GetQuery.ProductType?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            order: SvixContracts2.Connector.Request.GetQuery.Order? = nil,
            productType: SvixContracts2.Connector.Request.GetQuery.ProductType? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
            self.productType = productType
        }
    }
}

extension SvixContracts2.Connector.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var transformation: String
        public var uid: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var kind: SvixContracts2.Connector.Request.Create.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        @Named("productType")
        public var productType: SvixContracts2.Connector.Request.Create.ProductType?

        public init(
            name: String,
            transformation: String,
            uid: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            kind: SvixContracts2.Connector.Request.Create.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil,
            productType: SvixContracts2.Connector.Request.Create.ProductType? = nil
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

extension SvixContracts2.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var transformation: String
        public var name: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var kind: SvixContracts2.Connector.Request.Replace.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?

        public init(
            transformation: String,
            name: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            kind: SvixContracts2.Connector.Request.Replace.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil
        ) {
            self.transformation = transformation
            self.name = name
            self.logo = logo
            self.description = description
            self.kind = kind
            self.instructions = instructions
            self.allowedEventTypes = allowedEventTypes
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
        }
    }
}

extension SvixContracts2.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var kind: SvixContracts2.Connector.Request.Update.Kind?
        public var instructions: String?
        @Named("allowedEventTypes")
        public var allowedEventTypes: [String]?
        public var transformation: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?

        public init(
            name: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            kind: SvixContracts2.Connector.Request.Update.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            transformation: String? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil
        ) {
            self.name = name
            self.logo = logo
            self.description = description
            self.kind = kind
            self.instructions = instructions
            self.allowedEventTypes = allowedEventTypes
            self.transformation = transformation
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
        }
    }
}

extension SvixContracts2.Connector.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Connector.Request.GetQuery.ProductType {
    public var description: String { rawValue }
}

extension SvixContracts2.Connector.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.Connector.Request.GetQuery {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dispatch = "Dispatch"
        case stream = "Stream"
    }
}

extension SvixContracts2.Connector.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Connector.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Connector.Request.Create.Kind {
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

extension SvixContracts2.Connector.Request.Create.ProductType {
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

extension SvixContracts2.Connector.Request.Create {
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

extension SvixContracts2.Connector.Request.Create {
    public enum ProductType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispatch
        case stream
        case other(String)
    }
}

extension SvixContracts2.Connector.Request.Replace.Kind {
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

extension SvixContracts2.Connector.Request.Replace {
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

extension SvixContracts2.Connector.Request.Update.Kind {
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

extension SvixContracts2.Connector.Request.Update {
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
