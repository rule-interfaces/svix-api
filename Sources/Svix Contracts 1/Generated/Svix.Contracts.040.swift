public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Svix_Types

extension SvixContracts1.App.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: SvixContracts1.App.Stats.Attempts.Request.GetQuery) async throws(Svix.Failure) -> Svix.AppAttemptStatsOut
        }
    }
}

extension SvixContracts1.App.Stats.Attempts: HTTP.Interface {}

extension SvixContracts1.App.Stats.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "stats/attempts"
        HTTP.Query.form(SvixContracts1.App.Stats.Attempts.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Stats.Attempts {
    public enum Request {}
}

extension SvixContracts1.App.Stats.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventTypes: [String]?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, eventTypes: [String]? = nil) {
            self.since = since
            self.until = until
            self.eventTypes = eventTypes
        }
    }
}
