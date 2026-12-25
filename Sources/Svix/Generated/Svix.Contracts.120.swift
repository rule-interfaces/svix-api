public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Stats.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: Svix.API.Stats.App.Attempt.Request.GetQuery) async throws(Svix.Failure) -> Svix.AttemptStatisticsResponse
        }
    }
}

extension Svix.API.Stats.App.Attempt: HTTP.Interface {}

extension Svix.API.Stats.App.Attempt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stats/app"
        \.appId
        "attempt"
        HTTP.Query.form(Svix.API.Stats.App.Attempt.Request.GetQuery.self)
    }
}

extension Svix.API.Stats.App.Attempt {
    public enum Request {}
}

extension Svix.API.Stats.App.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?
        public var period: Svix.API.Stats.App.Attempt.Request.GetQuery.Period?
        public var eventTypes: [String]?

        public init(startDate: String? = nil, endDate: String? = nil, period: Svix.API.Stats.App.Attempt.Request.GetQuery.Period? = nil, eventTypes: [String]? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.period = period
            self.eventTypes = eventTypes
        }
    }
}

extension Svix.API.Stats.App.Attempt.Request.GetQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded {
        case oneDay = "OneDay"
        case oneHour = "OneHour"
        case fiveMinutes = "FiveMinutes"
    }
}
