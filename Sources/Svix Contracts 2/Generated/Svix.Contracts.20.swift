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

extension SvixContracts2.Stats.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: SvixContracts2.Stats.App.Attempt.Request.GetQuery) async throws(Svix.Failure) -> Svix.AttemptStatisticsResponse
        }
    }
}

extension SvixContracts2.Stats.App.Attempt: HTTP.Interface {}

extension SvixContracts2.Stats.App.Attempt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stats/app"
        \.appId
        "attempt"
        HTTP.Query.form(SvixContracts2.Stats.App.Attempt.Request.GetQuery.self)
    }
}

extension SvixContracts2.Stats.App.Attempt {
    public enum Request {}
}

extension SvixContracts2.Stats.App.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var period: SvixContracts2.Stats.App.Attempt.Request.GetQuery.Period?
        public var eventTypes: [String]?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            period: SvixContracts2.Stats.App.Attempt.Request.GetQuery.Period? = nil,
            eventTypes: [String]? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.period = period
            self.eventTypes = eventTypes
        }
    }
}

extension SvixContracts2.Stats.App.Attempt.Request.GetQuery.Period {
    public var description: String { rawValue }
}

extension SvixContracts2.Stats.App.Attempt.Request.GetQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneDay = "OneDay"
        case oneHour = "OneHour"
        case fiveMinutes = "FiveMinutes"
    }
}
