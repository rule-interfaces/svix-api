import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Ingest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Source: Source.Interface, Sendable {
        public protocol Interface {
            var token: SvixContracts2.Ingest.Source.Token { get }
            var log: SvixContracts2.Ingest.Source.Log { get }
            var endpoint: SvixContracts2.Ingest.Source.Endpoint { get }
            func get(_ query: SvixContracts2.Ingest.Source.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseIngestSourceOut
            func create(_ headers: SvixContracts2.Ingest.Source.Request.CreateHeaders, _ request: SvixContracts2.Ingest.Source.Request.Create) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func get(sourceId: String) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func replace(sourceId: String, _ request: SvixContracts2.Ingest.Source.Request.Replace) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.IngestSourceOut>
            func update(sourceId: String, _ request: SvixContracts2.Ingest.Source.Request.Update) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func delete(sourceId: String) async throws(Svix.Failure)
            func dashboard(
                sourceId: String,
                _ headers: SvixContracts2.Ingest.Source.Request.DashboardHeaders,
                _ request: SvixContracts2.Ingest.Source.Request.Dashboard
            ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut
        }
    }
}

extension SvixContracts2.Ingest.Source: HTTP.Interface {}

extension SvixContracts2.Ingest.Source.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        HTTP.Query.form(SvixContracts2.Ingest.Source.Request.GetQuery.self)
    }
}

extension SvixContracts2.Ingest.Source.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        HTTP.Header.record(SvixContracts2.Ingest.Source.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Ingest.Source.Request.Create.self)
    }
}

extension SvixContracts2.Ingest.Source.GetSourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
    }
}

extension SvixContracts2.Ingest.Source.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ingest/api/v1/source"
        \.sourceId
        HTTP.Body.json(SvixContracts2.Ingest.Source.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.IngestSourceOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.IngestSourceOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.Ingest.Source.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ingest/api/v1/source"
        \.sourceId
        HTTP.Body.json(SvixContracts2.Ingest.Source.Request.Update.self)
    }
}

extension SvixContracts2.Ingest.Source.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ingest/api/v1/source"
        \.sourceId
    }
}

extension SvixContracts2.Ingest.Source.Dashboard: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        \.sourceId
        "dashboard"
        HTTP.Header.record(SvixContracts2.Ingest.Source.Request.DashboardHeaders.self)
        HTTP.Body.json(SvixContracts2.Ingest.Source.Request.Dashboard.self)
    }
}

extension SvixContracts2.Ingest.Source {
    public enum Request {}
}

extension SvixContracts2.Ingest.Source.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Ingest.Source.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Ingest.Source.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.Ingest.Source.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Ingest.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: SvixContracts2.Ingest.Source.Request.Create.TypeValue
        public var uid: String?
        public var metadata: [String: String]?
        public var config: SvixContracts2.Ingest.Source.Request.Create.Config?

        public init(
            name: String,
            type: SvixContracts2.Ingest.Source.Request.Create.TypeValue,
            uid: String? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts2.Ingest.Source.Request.Create.Config? = nil
        ) {
            self.name = name
            self.type = type
            self.uid = uid
            self.metadata = metadata
            self.config = config
        }
    }
}

extension SvixContracts2.Ingest.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: SvixContracts2.Ingest.Source.Request.Replace.TypeValue
        public var uid: String?
        public var metadata: [String: String]?
        public var config: SvixContracts2.Ingest.Source.Request.Replace.Config?

        public init(
            name: String,
            type: SvixContracts2.Ingest.Source.Request.Replace.TypeValue,
            uid: String? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts2.Ingest.Source.Request.Replace.Config? = nil
        ) {
            self.name = name
            self.type = type
            self.uid = uid
            self.metadata = metadata
            self.config = config
        }
    }
}

extension SvixContracts2.Ingest.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension SvixContracts2.Ingest.Source.Request {
    public struct DashboardHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Ingest.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dashboard: Hashable, Sendable, JSON.Coded {
        public var expiry: UInt64?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(expiry: UInt64? = nil, readOnly: Bool? = nil) {
            self.expiry = expiry
            self.readOnly = readOnly
        }
    }
}

extension SvixContracts2.Ingest.Source.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Ingest.Source.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.Ingest.Source.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Ingest.Source.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Ingest.Source.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic-webhook": .genericWebhook
            case "generic": .generic
            case "cron": .cron
            case "adobe-sign": .adobeSign
            case "ascend": .ascend
            case "beehiiv": .beehiiv
            case "bitbucket": .bitbucket
            case "brex": .brex
            case "checkbook": .checkbook
            case "clerk": .clerk
            case "docusign": .docusign
            case "easypost": .easypost
            case "github": .github
            case "guesty": .guesty
            case "hubspot": .hubspot
            case "incident-io": .incidentIo
            case "lithic": .lithic
            case "merge": .merge
            case "meta": .meta
            case "nango": .nango
            case "nash": .nash
            case "openclaw": .openclaw
            case "orum-io": .orumIo
            case "panda-doc": .pandaDoc
            case "port-io": .portIo
            case "pleo": .pleo
            case "psi-fi": .psiFi
            case "replicate": .replicate
            case "resend": .resend
            case "rutter": .rutter
            case "safebase": .safebase
            case "sardine": .sardine
            case "segment": .segment
            case "shopify": .shopify
            case "slack": .slack
            case "stripe": .stripe
            case "stych": .stych
            case "svix": .svix
            case "zoom": .zoom
            case "tailscale": .tailscale
            case "telnyx": .telnyx
            case "tricentis-qtest": .tricentisQtest
            case "vapi": .vapi
            case "open-ai": .openAi
            case "render": .render
            case "veriff": .veriff
            case "airwallex": .airwallex
            case "vgs": .vgs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericWebhook: "generic-webhook"
        case .generic: "generic"
        case .cron: "cron"
        case .adobeSign: "adobe-sign"
        case .ascend: "ascend"
        case .beehiiv: "beehiiv"
        case .bitbucket: "bitbucket"
        case .brex: "brex"
        case .checkbook: "checkbook"
        case .clerk: "clerk"
        case .docusign: "docusign"
        case .easypost: "easypost"
        case .github: "github"
        case .guesty: "guesty"
        case .hubspot: "hubspot"
        case .incidentIo: "incident-io"
        case .lithic: "lithic"
        case .merge: "merge"
        case .meta: "meta"
        case .nango: "nango"
        case .nash: "nash"
        case .openclaw: "openclaw"
        case .orumIo: "orum-io"
        case .pandaDoc: "panda-doc"
        case .portIo: "port-io"
        case .pleo: "pleo"
        case .psiFi: "psi-fi"
        case .replicate: "replicate"
        case .resend: "resend"
        case .rutter: "rutter"
        case .safebase: "safebase"
        case .sardine: "sardine"
        case .segment: "segment"
        case .shopify: "shopify"
        case .slack: "slack"
        case .stripe: "stripe"
        case .stych: "stych"
        case .svix: "svix"
        case .zoom: "zoom"
        case .tailscale: "tailscale"
        case .telnyx: "telnyx"
        case .tricentisQtest: "tricentis-qtest"
        case .vapi: "vapi"
        case .openAi: "open-ai"
        case .render: "render"
        case .veriff: "veriff"
        case .airwallex: "airwallex"
        case .vgs: "vgs"
        case .other(let value): value
        }
    }
}

extension SvixContracts2.Ingest.Source.Request.Create.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Svix.has(json, ["payload", "schedule"]) { return .cronConfig(try Svix.CronConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["secret", "verifyToken"]) { return .metaConfig(try Svix.MetaConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["clientId"]) { return .adobeSignConfig(try Svix.AdobeSignConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .ascendConfig(try Svix.AscendConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .svixConfig(try Svix.SvixConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .bitbucketConfig(try Svix.BitbucketConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .checkbookConfig(try Svix.CheckbookConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .mergeConfig(try Svix.MergeConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .nangoConfig(try Svix.NangoConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .openClawConfig(try Svix.OpenClawConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["publicKey"]) {
                    do throws(JSON.Error) {
                        return .orumIoConfig(try Svix.OrumIoConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .pandaDocConfig(try Svix.PandaDocConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .portIoConfig(try Svix.PortIoConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .rutterConfig(try Svix.RutterConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .shopifyConfig(try Svix.ShopifyConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .slackConfig(try Svix.SlackConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .stripeConfig(try Svix.StripeConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .zoomConfig(try Svix.ZoomConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .tailscaleConfig(try Svix.TailscaleConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["publicKey"]) { return .telnyxConfig(try Svix.TelnyxConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .tricentisQtestConfig(try Svix.TricentisQtestConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .vapiConfig(try Svix.VapiConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .veriffConfig(try Svix.VeriffConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .airwallexConfig(try Svix.AirwallexConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) { return .vgsConfig(try Svix.VgsConfig.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .genericWebhookConfig(try Svix.GenericWebhookConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .docusignConfig(try Svix.DocusignConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .easypostConfig(try Svix.EasypostConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .githubConfig(try Svix.GithubConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hubspotConfig(try Svix.HubspotConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .segmentConfig(try Svix.SegmentConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .genericWebhookConfig(let value): try Svix.GenericWebhookConfig.coder.json(value)
                case .cronConfig(let value): try Svix.CronConfig.coder.json(value)
                case .adobeSignConfig(let value): try Svix.AdobeSignConfig.coder.json(value)
                case .ascendConfig(let value): try Svix.AscendConfig.coder.json(value)
                case .svixConfig(let value): try Svix.SvixConfig.coder.json(value)
                case .bitbucketConfig(let value): try Svix.BitbucketConfig.coder.json(value)
                case .checkbookConfig(let value): try Svix.CheckbookConfig.coder.json(value)
                case .docusignConfig(let value): try Svix.DocusignConfig.coder.json(value)
                case .easypostConfig(let value): try Svix.EasypostConfig.coder.json(value)
                case .githubConfig(let value): try Svix.GithubConfig.coder.json(value)
                case .hubspotConfig(let value): try Svix.HubspotConfig.coder.json(value)
                case .mergeConfig(let value): try Svix.MergeConfig.coder.json(value)
                case .metaConfig(let value): try Svix.MetaConfig.coder.json(value)
                case .nangoConfig(let value): try Svix.NangoConfig.coder.json(value)
                case .openClawConfig(let value): try Svix.OpenClawConfig.coder.json(value)
                case .orumIoConfig(let value): try Svix.OrumIoConfig.coder.json(value)
                case .pandaDocConfig(let value): try Svix.PandaDocConfig.coder.json(value)
                case .portIoConfig(let value): try Svix.PortIoConfig.coder.json(value)
                case .rutterConfig(let value): try Svix.RutterConfig.coder.json(value)
                case .segmentConfig(let value): try Svix.SegmentConfig.coder.json(value)
                case .shopifyConfig(let value): try Svix.ShopifyConfig.coder.json(value)
                case .slackConfig(let value): try Svix.SlackConfig.coder.json(value)
                case .stripeConfig(let value): try Svix.StripeConfig.coder.json(value)
                case .zoomConfig(let value): try Svix.ZoomConfig.coder.json(value)
                case .tailscaleConfig(let value): try Svix.TailscaleConfig.coder.json(value)
                case .telnyxConfig(let value): try Svix.TelnyxConfig.coder.json(value)
                case .tricentisQtestConfig(let value): try Svix.TricentisQtestConfig.coder.json(value)
                case .vapiConfig(let value): try Svix.VapiConfig.coder.json(value)
                case .veriffConfig(let value): try Svix.VeriffConfig.coder.json(value)
                case .airwallexConfig(let value): try Svix.AirwallexConfig.coder.json(value)
                case .vgsConfig(let value): try Svix.VgsConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SvixContracts2.Ingest.Source.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericWebhook
        case generic
        case cron
        case adobeSign
        case ascend
        case beehiiv
        case bitbucket
        case brex
        case checkbook
        case clerk
        case docusign
        case easypost
        case github
        case guesty
        case hubspot
        case incidentIo
        case lithic
        case merge
        case meta
        case nango
        case nash
        case openclaw
        case orumIo
        case pandaDoc
        case portIo
        case pleo
        case psiFi
        case replicate
        case resend
        case rutter
        case safebase
        case sardine
        case segment
        case shopify
        case slack
        case stripe
        case stych
        case svix
        case zoom
        case tailscale
        case telnyx
        case tricentisQtest
        case vapi
        case openAi
        case render
        case veriff
        case airwallex
        case vgs
        case other(String)
    }
}

extension SvixContracts2.Ingest.Source.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case genericWebhookConfig(Svix.GenericWebhookConfig)
        indirect case cronConfig(Svix.CronConfig)
        indirect case adobeSignConfig(Svix.AdobeSignConfig)
        indirect case ascendConfig(Svix.AscendConfig)
        indirect case svixConfig(Svix.SvixConfig)
        indirect case bitbucketConfig(Svix.BitbucketConfig)
        indirect case checkbookConfig(Svix.CheckbookConfig)
        indirect case docusignConfig(Svix.DocusignConfig)
        indirect case easypostConfig(Svix.EasypostConfig)
        indirect case githubConfig(Svix.GithubConfig)
        indirect case hubspotConfig(Svix.HubspotConfig)
        indirect case mergeConfig(Svix.MergeConfig)
        indirect case metaConfig(Svix.MetaConfig)
        indirect case nangoConfig(Svix.NangoConfig)
        indirect case openClawConfig(Svix.OpenClawConfig)
        indirect case orumIoConfig(Svix.OrumIoConfig)
        indirect case pandaDocConfig(Svix.PandaDocConfig)
        indirect case portIoConfig(Svix.PortIoConfig)
        indirect case rutterConfig(Svix.RutterConfig)
        indirect case segmentConfig(Svix.SegmentConfig)
        indirect case shopifyConfig(Svix.ShopifyConfig)
        indirect case slackConfig(Svix.SlackConfig)
        indirect case stripeConfig(Svix.StripeConfig)
        indirect case zoomConfig(Svix.ZoomConfig)
        indirect case tailscaleConfig(Svix.TailscaleConfig)
        indirect case telnyxConfig(Svix.TelnyxConfig)
        indirect case tricentisQtestConfig(Svix.TricentisQtestConfig)
        indirect case vapiConfig(Svix.VapiConfig)
        indirect case veriffConfig(Svix.VeriffConfig)
        indirect case airwallexConfig(Svix.AirwallexConfig)
        indirect case vgsConfig(Svix.VgsConfig)
        case other(JSON)
    }
}

extension SvixContracts2.Ingest.Source.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic-webhook": .genericWebhook
            case "generic": .generic
            case "cron": .cron
            case "adobe-sign": .adobeSign
            case "ascend": .ascend
            case "beehiiv": .beehiiv
            case "bitbucket": .bitbucket
            case "brex": .brex
            case "checkbook": .checkbook
            case "clerk": .clerk
            case "docusign": .docusign
            case "easypost": .easypost
            case "github": .github
            case "guesty": .guesty
            case "hubspot": .hubspot
            case "incident-io": .incidentIo
            case "lithic": .lithic
            case "merge": .merge
            case "meta": .meta
            case "nango": .nango
            case "nash": .nash
            case "openclaw": .openclaw
            case "orum-io": .orumIo
            case "panda-doc": .pandaDoc
            case "port-io": .portIo
            case "pleo": .pleo
            case "psi-fi": .psiFi
            case "replicate": .replicate
            case "resend": .resend
            case "rutter": .rutter
            case "safebase": .safebase
            case "sardine": .sardine
            case "segment": .segment
            case "shopify": .shopify
            case "slack": .slack
            case "stripe": .stripe
            case "stych": .stych
            case "svix": .svix
            case "zoom": .zoom
            case "tailscale": .tailscale
            case "telnyx": .telnyx
            case "tricentis-qtest": .tricentisQtest
            case "vapi": .vapi
            case "open-ai": .openAi
            case "render": .render
            case "veriff": .veriff
            case "airwallex": .airwallex
            case "vgs": .vgs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericWebhook: "generic-webhook"
        case .generic: "generic"
        case .cron: "cron"
        case .adobeSign: "adobe-sign"
        case .ascend: "ascend"
        case .beehiiv: "beehiiv"
        case .bitbucket: "bitbucket"
        case .brex: "brex"
        case .checkbook: "checkbook"
        case .clerk: "clerk"
        case .docusign: "docusign"
        case .easypost: "easypost"
        case .github: "github"
        case .guesty: "guesty"
        case .hubspot: "hubspot"
        case .incidentIo: "incident-io"
        case .lithic: "lithic"
        case .merge: "merge"
        case .meta: "meta"
        case .nango: "nango"
        case .nash: "nash"
        case .openclaw: "openclaw"
        case .orumIo: "orum-io"
        case .pandaDoc: "panda-doc"
        case .portIo: "port-io"
        case .pleo: "pleo"
        case .psiFi: "psi-fi"
        case .replicate: "replicate"
        case .resend: "resend"
        case .rutter: "rutter"
        case .safebase: "safebase"
        case .sardine: "sardine"
        case .segment: "segment"
        case .shopify: "shopify"
        case .slack: "slack"
        case .stripe: "stripe"
        case .stych: "stych"
        case .svix: "svix"
        case .zoom: "zoom"
        case .tailscale: "tailscale"
        case .telnyx: "telnyx"
        case .tricentisQtest: "tricentis-qtest"
        case .vapi: "vapi"
        case .openAi: "open-ai"
        case .render: "render"
        case .veriff: "veriff"
        case .airwallex: "airwallex"
        case .vgs: "vgs"
        case .other(let value): value
        }
    }
}

extension SvixContracts2.Ingest.Source.Request.Replace.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Svix.has(json, ["payload", "schedule"]) { return .cronConfig(try Svix.CronConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["secret", "verifyToken"]) { return .metaConfig(try Svix.MetaConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["clientId"]) { return .adobeSignConfig(try Svix.AdobeSignConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .ascendConfig(try Svix.AscendConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .svixConfig(try Svix.SvixConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .bitbucketConfig(try Svix.BitbucketConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .checkbookConfig(try Svix.CheckbookConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .mergeConfig(try Svix.MergeConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .nangoConfig(try Svix.NangoConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .openClawConfig(try Svix.OpenClawConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["publicKey"]) {
                    do throws(JSON.Error) {
                        return .orumIoConfig(try Svix.OrumIoConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .pandaDocConfig(try Svix.PandaDocConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .portIoConfig(try Svix.PortIoConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .rutterConfig(try Svix.RutterConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .shopifyConfig(try Svix.ShopifyConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .slackConfig(try Svix.SlackConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .stripeConfig(try Svix.StripeConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .zoomConfig(try Svix.ZoomConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .tailscaleConfig(try Svix.TailscaleConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["publicKey"]) { return .telnyxConfig(try Svix.TelnyxConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .tricentisQtestConfig(try Svix.TricentisQtestConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .vapiConfig(try Svix.VapiConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .veriffConfig(try Svix.VeriffConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) {
                    do throws(JSON.Error) {
                        return .airwallexConfig(try Svix.AirwallexConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["secret"]) { return .vgsConfig(try Svix.VgsConfig.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .genericWebhookConfig(try Svix.GenericWebhookConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .docusignConfig(try Svix.DocusignConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .easypostConfig(try Svix.EasypostConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .githubConfig(try Svix.GithubConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hubspotConfig(try Svix.HubspotConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .segmentConfig(try Svix.SegmentConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .genericWebhookConfig(let value): try Svix.GenericWebhookConfig.coder.json(value)
                case .cronConfig(let value): try Svix.CronConfig.coder.json(value)
                case .adobeSignConfig(let value): try Svix.AdobeSignConfig.coder.json(value)
                case .ascendConfig(let value): try Svix.AscendConfig.coder.json(value)
                case .svixConfig(let value): try Svix.SvixConfig.coder.json(value)
                case .bitbucketConfig(let value): try Svix.BitbucketConfig.coder.json(value)
                case .checkbookConfig(let value): try Svix.CheckbookConfig.coder.json(value)
                case .docusignConfig(let value): try Svix.DocusignConfig.coder.json(value)
                case .easypostConfig(let value): try Svix.EasypostConfig.coder.json(value)
                case .githubConfig(let value): try Svix.GithubConfig.coder.json(value)
                case .hubspotConfig(let value): try Svix.HubspotConfig.coder.json(value)
                case .mergeConfig(let value): try Svix.MergeConfig.coder.json(value)
                case .metaConfig(let value): try Svix.MetaConfig.coder.json(value)
                case .nangoConfig(let value): try Svix.NangoConfig.coder.json(value)
                case .openClawConfig(let value): try Svix.OpenClawConfig.coder.json(value)
                case .orumIoConfig(let value): try Svix.OrumIoConfig.coder.json(value)
                case .pandaDocConfig(let value): try Svix.PandaDocConfig.coder.json(value)
                case .portIoConfig(let value): try Svix.PortIoConfig.coder.json(value)
                case .rutterConfig(let value): try Svix.RutterConfig.coder.json(value)
                case .segmentConfig(let value): try Svix.SegmentConfig.coder.json(value)
                case .shopifyConfig(let value): try Svix.ShopifyConfig.coder.json(value)
                case .slackConfig(let value): try Svix.SlackConfig.coder.json(value)
                case .stripeConfig(let value): try Svix.StripeConfig.coder.json(value)
                case .zoomConfig(let value): try Svix.ZoomConfig.coder.json(value)
                case .tailscaleConfig(let value): try Svix.TailscaleConfig.coder.json(value)
                case .telnyxConfig(let value): try Svix.TelnyxConfig.coder.json(value)
                case .tricentisQtestConfig(let value): try Svix.TricentisQtestConfig.coder.json(value)
                case .vapiConfig(let value): try Svix.VapiConfig.coder.json(value)
                case .veriffConfig(let value): try Svix.VeriffConfig.coder.json(value)
                case .airwallexConfig(let value): try Svix.AirwallexConfig.coder.json(value)
                case .vgsConfig(let value): try Svix.VgsConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SvixContracts2.Ingest.Source.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericWebhook
        case generic
        case cron
        case adobeSign
        case ascend
        case beehiiv
        case bitbucket
        case brex
        case checkbook
        case clerk
        case docusign
        case easypost
        case github
        case guesty
        case hubspot
        case incidentIo
        case lithic
        case merge
        case meta
        case nango
        case nash
        case openclaw
        case orumIo
        case pandaDoc
        case portIo
        case pleo
        case psiFi
        case replicate
        case resend
        case rutter
        case safebase
        case sardine
        case segment
        case shopify
        case slack
        case stripe
        case stych
        case svix
        case zoom
        case tailscale
        case telnyx
        case tricentisQtest
        case vapi
        case openAi
        case render
        case veriff
        case airwallex
        case vgs
        case other(String)
    }
}

extension SvixContracts2.Ingest.Source.Request.Replace {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case genericWebhookConfig(Svix.GenericWebhookConfig)
        indirect case cronConfig(Svix.CronConfig)
        indirect case adobeSignConfig(Svix.AdobeSignConfig)
        indirect case ascendConfig(Svix.AscendConfig)
        indirect case svixConfig(Svix.SvixConfig)
        indirect case bitbucketConfig(Svix.BitbucketConfig)
        indirect case checkbookConfig(Svix.CheckbookConfig)
        indirect case docusignConfig(Svix.DocusignConfig)
        indirect case easypostConfig(Svix.EasypostConfig)
        indirect case githubConfig(Svix.GithubConfig)
        indirect case hubspotConfig(Svix.HubspotConfig)
        indirect case mergeConfig(Svix.MergeConfig)
        indirect case metaConfig(Svix.MetaConfig)
        indirect case nangoConfig(Svix.NangoConfig)
        indirect case openClawConfig(Svix.OpenClawConfig)
        indirect case orumIoConfig(Svix.OrumIoConfig)
        indirect case pandaDocConfig(Svix.PandaDocConfig)
        indirect case portIoConfig(Svix.PortIoConfig)
        indirect case rutterConfig(Svix.RutterConfig)
        indirect case segmentConfig(Svix.SegmentConfig)
        indirect case shopifyConfig(Svix.ShopifyConfig)
        indirect case slackConfig(Svix.SlackConfig)
        indirect case stripeConfig(Svix.StripeConfig)
        indirect case zoomConfig(Svix.ZoomConfig)
        indirect case tailscaleConfig(Svix.TailscaleConfig)
        indirect case telnyxConfig(Svix.TelnyxConfig)
        indirect case tricentisQtestConfig(Svix.TricentisQtestConfig)
        indirect case vapiConfig(Svix.VapiConfig)
        indirect case veriffConfig(Svix.VeriffConfig)
        indirect case airwallexConfig(Svix.AirwallexConfig)
        indirect case vgsConfig(Svix.VgsConfig)
        case other(JSON)
    }
}

extension SvixContracts2.Ingest.Source.Request.DashboardHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Ingest.Source.Request.DashboardHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
