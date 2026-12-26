public import JSON
public import JSON_Macros

extension Svix {
    public enum ConnectorOptions: Hashable, Sendable, JSON.Coded {
        indirect case custom(Svix.ConnectorOptions.Custom)
        indirect case agenticCommerceProtocol(Svix.ConnectorOptions.AgenticCommerceProtocol)
        indirect case closeCrm(Svix.ConnectorOptions.CloseCrm)
        indirect case customerIo(Svix.ConnectorOptions.CustomerIo)
        indirect case datadogTracing(Svix.ConnectorOptions.DatadogTracing)
        indirect case discord(Svix.ConnectorOptions.Discord)
        indirect case grafanaCloudTracing(Svix.ConnectorOptions.GrafanaCloudTracing)
        indirect case hubspot(Svix.ConnectorOptions.Hubspot)
        indirect case inngest(Svix.ConnectorOptions.Inngest)
        indirect case loops(Svix.ConnectorOptions.Loops)
        indirect case newRelicTracing(Svix.ConnectorOptions.NewRelicTracing)
        indirect case otel(Svix.ConnectorOptions.Otel)
        indirect case resend(Svix.ConnectorOptions.Resend)
        indirect case salesforce(Svix.ConnectorOptions.Salesforce)
        indirect case segment(Svix.ConnectorOptions.Segment)
        indirect case sendgrid(Svix.ConnectorOptions.Sendgrid)
        indirect case slack(Svix.ConnectorOptions.Slack)
        indirect case teams(Svix.ConnectorOptions.Teams)
        indirect case triggerDev(Svix.ConnectorOptions.TriggerDev)
        indirect case windmill(Svix.ConnectorOptions.Windmill)
        indirect case zapier(Svix.ConnectorOptions.Zapier)
        case other(JSON)
    }
}

extension Svix.ConnectorOptions.Custom.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Custom {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom = "Custom"
    }
}

extension Svix.ConnectorOptions.AgenticCommerceProtocol.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.AgenticCommerceProtocol {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agenticCommerceProtocol = "AgenticCommerceProtocol"
    }
}

extension Svix.ConnectorOptions.CloseCrm.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.CloseCrm {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case closeCrm = "CloseCRM"
    }
}

extension Svix.ConnectorOptions.CustomerIo.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.CustomerIo {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerIo = "CustomerIO"
    }
}

extension Svix.ConnectorOptions.DatadogTracing.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.DatadogTracing {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogTracing = "DatadogTracing"
    }
}

extension Svix.ConnectorOptions.Discord.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Discord {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case discord = "Discord"
    }
}

extension Svix.ConnectorOptions.GrafanaCloudTracing.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.GrafanaCloudTracing {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grafanaCloudTracing = "GrafanaCloudTracing"
    }
}

extension Svix.ConnectorOptions.Hubspot.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Hubspot {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hubspot = "Hubspot"
    }
}

extension Svix.ConnectorOptions.Inngest.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Inngest {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inngest = "Inngest"
    }
}

extension Svix.ConnectorOptions.Loops.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Loops {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loops = "Loops"
    }
}

extension Svix.ConnectorOptions.NewRelicTracing.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.NewRelicTracing {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newRelicTracing = "NewRelicTracing"
    }
}

extension Svix.ConnectorOptions.Otel.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Otel {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otel = "Otel"
    }
}

extension Svix.ConnectorOptions.Resend.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Resend {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resend = "Resend"
    }
}

extension Svix.ConnectorOptions.Salesforce.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Salesforce {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case salesforce = "Salesforce"
    }
}

extension Svix.ConnectorOptions.Segment.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Segment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment = "Segment"
    }
}

extension Svix.ConnectorOptions.Sendgrid.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Sendgrid {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendgrid = "Sendgrid"
    }
}

extension Svix.ConnectorOptions.Slack.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Slack {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slack = "Slack"
    }
}

extension Svix.ConnectorOptions.Teams.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Teams {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teams = "Teams"
    }
}

extension Svix.ConnectorOptions.TriggerDev.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.TriggerDev {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case triggerDev = "TriggerDev"
    }
}

extension Svix.ConnectorOptions.Windmill.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Windmill {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case windmill = "Windmill"
    }
}

extension Svix.ConnectorOptions.Zapier.Kind {
    public var description: String { rawValue }
}

extension Svix.ConnectorOptions.Zapier {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zapier = "Zapier"
    }
}

extension Svix.ConnectorOptions {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Custom") { return .custom(try Svix.ConnectorOptions.Custom.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("AgenticCommerceProtocol") { return .agenticCommerceProtocol(try Svix.ConnectorOptions.AgenticCommerceProtocol.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("CloseCRM") { return .closeCrm(try Svix.ConnectorOptions.CloseCrm.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("CustomerIO") { return .customerIo(try Svix.ConnectorOptions.CustomerIo.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("DatadogTracing") { return .datadogTracing(try Svix.ConnectorOptions.DatadogTracing.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Discord") { return .discord(try Svix.ConnectorOptions.Discord.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("GrafanaCloudTracing") { return .grafanaCloudTracing(try Svix.ConnectorOptions.GrafanaCloudTracing.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Hubspot") { return .hubspot(try Svix.ConnectorOptions.Hubspot.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Inngest") { return .inngest(try Svix.ConnectorOptions.Inngest.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Loops") { return .loops(try Svix.ConnectorOptions.Loops.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("NewRelicTracing") { return .newRelicTracing(try Svix.ConnectorOptions.NewRelicTracing.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Otel") { return .otel(try Svix.ConnectorOptions.Otel.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Resend") { return .resend(try Svix.ConnectorOptions.Resend.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Salesforce") { return .salesforce(try Svix.ConnectorOptions.Salesforce.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Segment") { return .segment(try Svix.ConnectorOptions.Segment.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Sendgrid") { return .sendgrid(try Svix.ConnectorOptions.Sendgrid.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Slack") { return .slack(try Svix.ConnectorOptions.Slack.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Teams") { return .teams(try Svix.ConnectorOptions.Teams.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("TriggerDev") { return .triggerDev(try Svix.ConnectorOptions.TriggerDev.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Windmill") { return .windmill(try Svix.ConnectorOptions.Windmill.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Zapier") { return .zapier(try Svix.ConnectorOptions.Zapier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .custom(let value): try Svix.ConnectorOptions.Custom.coder.json(value)
                case .agenticCommerceProtocol(let value): try Svix.ConnectorOptions.AgenticCommerceProtocol.coder.json(value)
                case .closeCrm(let value): try Svix.ConnectorOptions.CloseCrm.coder.json(value)
                case .customerIo(let value): try Svix.ConnectorOptions.CustomerIo.coder.json(value)
                case .datadogTracing(let value): try Svix.ConnectorOptions.DatadogTracing.coder.json(value)
                case .discord(let value): try Svix.ConnectorOptions.Discord.coder.json(value)
                case .grafanaCloudTracing(let value): try Svix.ConnectorOptions.GrafanaCloudTracing.coder.json(value)
                case .hubspot(let value): try Svix.ConnectorOptions.Hubspot.coder.json(value)
                case .inngest(let value): try Svix.ConnectorOptions.Inngest.coder.json(value)
                case .loops(let value): try Svix.ConnectorOptions.Loops.coder.json(value)
                case .newRelicTracing(let value): try Svix.ConnectorOptions.NewRelicTracing.coder.json(value)
                case .otel(let value): try Svix.ConnectorOptions.Otel.coder.json(value)
                case .resend(let value): try Svix.ConnectorOptions.Resend.coder.json(value)
                case .salesforce(let value): try Svix.ConnectorOptions.Salesforce.coder.json(value)
                case .segment(let value): try Svix.ConnectorOptions.Segment.coder.json(value)
                case .sendgrid(let value): try Svix.ConnectorOptions.Sendgrid.coder.json(value)
                case .slack(let value): try Svix.ConnectorOptions.Slack.coder.json(value)
                case .teams(let value): try Svix.ConnectorOptions.Teams.coder.json(value)
                case .triggerDev(let value): try Svix.ConnectorOptions.TriggerDev.coder.json(value)
                case .windmill(let value): try Svix.ConnectorOptions.Windmill.coder.json(value)
                case .zapier(let value): try Svix.ConnectorOptions.Zapier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Custom.Kind
        public var options: Svix.CustomConnectorOptions

        public init(options: Svix.CustomConnectorOptions) {
            self.options = options
            self.kind = .custom
        }

        private init(kind: Svix.ConnectorOptions.Custom.Kind, options: Svix.CustomConnectorOptions) {
            self.kind = kind
            self.options = options
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgenticCommerceProtocol: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.AgenticCommerceProtocol.Kind

        public init() {
            self.kind = .agenticCommerceProtocol
        }

        private init(kind: Svix.ConnectorOptions.AgenticCommerceProtocol.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloseCrm: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.CloseCrm.Kind

        public init() {
            self.kind = .closeCrm
        }

        private init(kind: Svix.ConnectorOptions.CloseCrm.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerIo: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.CustomerIo.Kind

        public init() {
            self.kind = .customerIo
        }

        private init(kind: Svix.ConnectorOptions.CustomerIo.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatadogTracing: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.DatadogTracing.Kind

        public init() {
            self.kind = .datadogTracing
        }

        private init(kind: Svix.ConnectorOptions.DatadogTracing.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discord: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Discord.Kind

        public init() {
            self.kind = .discord
        }

        private init(kind: Svix.ConnectorOptions.Discord.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrafanaCloudTracing: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.GrafanaCloudTracing.Kind

        public init() {
            self.kind = .grafanaCloudTracing
        }

        private init(kind: Svix.ConnectorOptions.GrafanaCloudTracing.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hubspot: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Hubspot.Kind

        public init() {
            self.kind = .hubspot
        }

        private init(kind: Svix.ConnectorOptions.Hubspot.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inngest: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Inngest.Kind

        public init() {
            self.kind = .inngest
        }

        private init(kind: Svix.ConnectorOptions.Inngest.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Loops: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Loops.Kind

        public init() {
            self.kind = .loops
        }

        private init(kind: Svix.ConnectorOptions.Loops.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewRelicTracing: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.NewRelicTracing.Kind

        public init() {
            self.kind = .newRelicTracing
        }

        private init(kind: Svix.ConnectorOptions.NewRelicTracing.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otel: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Otel.Kind

        public init() {
            self.kind = .otel
        }

        private init(kind: Svix.ConnectorOptions.Otel.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resend: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Resend.Kind

        public init() {
            self.kind = .resend
        }

        private init(kind: Svix.ConnectorOptions.Resend.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Salesforce: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Salesforce.Kind

        public init() {
            self.kind = .salesforce
        }

        private init(kind: Svix.ConnectorOptions.Salesforce.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Segment.Kind

        public init() {
            self.kind = .segment
        }

        private init(kind: Svix.ConnectorOptions.Segment.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sendgrid: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Sendgrid.Kind

        public init() {
            self.kind = .sendgrid
        }

        private init(kind: Svix.ConnectorOptions.Sendgrid.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slack: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Slack.Kind

        public init() {
            self.kind = .slack
        }

        private init(kind: Svix.ConnectorOptions.Slack.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Teams: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Teams.Kind

        public init() {
            self.kind = .teams
        }

        private init(kind: Svix.ConnectorOptions.Teams.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerDev: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.TriggerDev.Kind

        public init() {
            self.kind = .triggerDev
        }

        private init(kind: Svix.ConnectorOptions.TriggerDev.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Windmill: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Windmill.Kind

        public init() {
            self.kind = .windmill
        }

        private init(kind: Svix.ConnectorOptions.Windmill.Kind) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zapier: Hashable, Sendable, JSON.Coded {
        public let kind: Svix.ConnectorOptions.Zapier.Kind

        public init() {
            self.kind = .zapier
        }

        private init(kind: Svix.ConnectorOptions.Zapier.Kind) {
            self.kind = kind
        }
    }
}
