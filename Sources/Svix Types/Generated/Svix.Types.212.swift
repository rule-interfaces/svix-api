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
    public struct IngestSourceOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: [String: String]
        public var type: Svix.IngestSourceOut.TypeValue
        public var uid: String?
        @Named("ingestUrl")
        public var ingestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var config: Svix.IngestSourceOut.Config?

        public init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: [String: String],
            type: Svix.IngestSourceOut.TypeValue,
            uid: String? = nil,
            ingestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            config: Svix.IngestSourceOut.Config? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.type = type
            self.uid = uid
            self.ingestUrl = ingestUrl
            self.config = config
        }
    }
}

extension Svix.IngestSourceOut.TypeValue {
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
            case "psi-fi": .psiFi
            case "pleo": .pleo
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
        case .psiFi: "psi-fi"
        case .pleo: "pleo"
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

extension Svix.IngestSourceOut.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Svix.has(json, ["payload", "schedule"]) { return .cronConfig(try Svix.CronConfig.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["publicKey"]) {
                    do throws(JSON.Error) {
                        return .orumIoConfigOut(try Svix.OrumIoConfigOut.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["publicKey"]) { return .telnyxConfigOut(try Svix.TelnyxConfigOut.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .genericWebhookConfigOut(try Svix.GenericWebhookConfigOut.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .adobeSignConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .ascendConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .svixConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .bitbucketConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .checkbookConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .docusignConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .easypostConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .githubConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hubspotConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mergeConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .metaConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .nangoConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .openClawConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .pandaDocConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .portIoConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .rutterConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .segmentConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .shopifyConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .slackConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .stripeConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zoomConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tailscaleConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tricentisQtestConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .vapiConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .veriffConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .airwallexConfigOut(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .vgsConfigOut(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .genericWebhookConfigOut(let value): try Svix.GenericWebhookConfigOut.coder.json(value)
                case .cronConfig(let value): try Svix.CronConfig.coder.json(value)
                case .adobeSignConfigOut(let value): try JSON.coder.json(value)
                case .ascendConfigOut(let value): try JSON.coder.json(value)
                case .svixConfigOut(let value): try JSON.coder.json(value)
                case .bitbucketConfigOut(let value): try JSON.coder.json(value)
                case .checkbookConfigOut(let value): try JSON.coder.json(value)
                case .docusignConfigOut(let value): try JSON.coder.json(value)
                case .easypostConfigOut(let value): try JSON.coder.json(value)
                case .githubConfigOut(let value): try JSON.coder.json(value)
                case .hubspotConfigOut(let value): try JSON.coder.json(value)
                case .mergeConfigOut(let value): try JSON.coder.json(value)
                case .metaConfigOut(let value): try JSON.coder.json(value)
                case .nangoConfigOut(let value): try JSON.coder.json(value)
                case .openClawConfigOut(let value): try JSON.coder.json(value)
                case .orumIoConfigOut(let value): try Svix.OrumIoConfigOut.coder.json(value)
                case .pandaDocConfigOut(let value): try JSON.coder.json(value)
                case .portIoConfigOut(let value): try JSON.coder.json(value)
                case .rutterConfigOut(let value): try JSON.coder.json(value)
                case .segmentConfigOut(let value): try JSON.coder.json(value)
                case .shopifyConfigOut(let value): try JSON.coder.json(value)
                case .slackConfigOut(let value): try JSON.coder.json(value)
                case .stripeConfigOut(let value): try JSON.coder.json(value)
                case .zoomConfigOut(let value): try JSON.coder.json(value)
                case .tailscaleConfigOut(let value): try JSON.coder.json(value)
                case .telnyxConfigOut(let value): try Svix.TelnyxConfigOut.coder.json(value)
                case .tricentisQtestConfigOut(let value): try JSON.coder.json(value)
                case .vapiConfigOut(let value): try JSON.coder.json(value)
                case .veriffConfigOut(let value): try JSON.coder.json(value)
                case .airwallexConfigOut(let value): try JSON.coder.json(value)
                case .vgsConfigOut(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Svix.IngestSourceOut {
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
        case psiFi
        case pleo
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

extension Svix.IngestSourceOut {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case genericWebhookConfigOut(Svix.GenericWebhookConfigOut)
        indirect case cronConfig(Svix.CronConfig)
        indirect case adobeSignConfigOut(JSON)
        indirect case ascendConfigOut(JSON)
        indirect case svixConfigOut(JSON)
        indirect case bitbucketConfigOut(JSON)
        indirect case checkbookConfigOut(JSON)
        indirect case docusignConfigOut(JSON)
        indirect case easypostConfigOut(JSON)
        indirect case githubConfigOut(JSON)
        indirect case hubspotConfigOut(JSON)
        indirect case mergeConfigOut(JSON)
        indirect case metaConfigOut(JSON)
        indirect case nangoConfigOut(JSON)
        indirect case openClawConfigOut(JSON)
        indirect case orumIoConfigOut(Svix.OrumIoConfigOut)
        indirect case pandaDocConfigOut(JSON)
        indirect case portIoConfigOut(JSON)
        indirect case rutterConfigOut(JSON)
        indirect case segmentConfigOut(JSON)
        indirect case shopifyConfigOut(JSON)
        indirect case slackConfigOut(JSON)
        indirect case stripeConfigOut(JSON)
        indirect case zoomConfigOut(JSON)
        indirect case tailscaleConfigOut(JSON)
        indirect case telnyxConfigOut(Svix.TelnyxConfigOut)
        indirect case tricentisQtestConfigOut(JSON)
        indirect case vapiConfigOut(JSON)
        indirect case veriffConfigOut(JSON)
        indirect case airwallexConfigOut(JSON)
        indirect case vgsConfigOut(JSON)
        case other(JSON)
    }
}
