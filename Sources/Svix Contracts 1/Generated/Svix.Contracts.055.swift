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

extension SvixContracts1.App.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttemptStats: AttemptStats.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String, _ query: SvixContracts1.App.Endpoint.AttemptStats.Request.GetQuery) async throws(Svix.Failure) -> Svix.EndpointAttemptStats
        }
    }
}

extension SvixContracts1.App.Endpoint.AttemptStats: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.AttemptStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "attempt-stats"
        HTTP.Query.form(SvixContracts1.App.Endpoint.AttemptStats.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Endpoint.AttemptStats {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.AttemptStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.since = since
            self.until = until
        }
    }
}
