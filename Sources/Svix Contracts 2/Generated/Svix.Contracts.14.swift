public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Stats.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: SvixContracts2.Stats.Usage.App.Request.CreateHeaders, _ request: SvixContracts2.Stats.Usage.App.Request.Create) async throws(Svix.Failure) -> Svix.AppUsageStatsOut
        }
    }
}

extension SvixContracts2.Stats.Usage.App: HTTP.Interface {}

extension SvixContracts2.Stats.Usage.App.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stats/usage/app"
        HTTP.Header.record(SvixContracts2.Stats.Usage.App.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Stats.Usage.App.Request.Create.self)
    }
}

extension SvixContracts2.Stats.Usage.App {
    public enum Request {}
}

extension SvixContracts2.Stats.Usage.App.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stats.Usage.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("appIds")
        public var appIds: [String]?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, appIds: [String]? = nil) {
            self.since = since
            self.until = until
            self.appIds = appIds
        }
    }
}

extension SvixContracts2.Stats.Usage.App.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stats.Usage.App.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
