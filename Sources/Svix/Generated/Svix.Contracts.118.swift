public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Stats.App.Ep {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String, _ query: Svix.API.Stats.App.Ep.Attempt.Request.GetQuery) async throws(Svix.Failure) -> Svix.EndpointAttemptStatisticsResponse
        }
    }
}

extension Svix.API.Stats.App.Ep.Attempt: HTTP.Interface {}

extension Svix.API.Stats.App.Ep.Attempt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stats/app"
        \.appId
        "ep"
        \.endpointId
        "attempt"
        HTTP.Query.form(Svix.API.Stats.App.Ep.Attempt.Request.GetQuery.self)
    }
}

extension Svix.API.Stats.App.Ep.Attempt {
    public enum Request {}
}

extension Svix.API.Stats.App.Ep.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?

        public init(startDate: String? = nil, endDate: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
