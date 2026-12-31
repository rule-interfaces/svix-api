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

extension SvixContracts2.Stats.App.Ep {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String, _ query: SvixContracts2.Stats.App.Ep.Attempt.Request.GetQuery) async throws(Svix.Failure) -> Svix.EndpointAttemptStatisticsResponse
        }
    }
}

extension SvixContracts2.Stats.App.Ep.Attempt: HTTP.Interface {}

extension SvixContracts2.Stats.App.Ep.Attempt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stats/app"
        \.appId
        "ep"
        \.endpointId
        "attempt"
        HTTP.Query.form(SvixContracts2.Stats.App.Ep.Attempt.Request.GetQuery.self)
    }
}

extension SvixContracts2.Stats.App.Ep.Attempt {
    public enum Request {}
}

extension SvixContracts2.Stats.App.Ep.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
