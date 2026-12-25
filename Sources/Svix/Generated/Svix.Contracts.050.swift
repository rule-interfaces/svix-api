public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttemptStats: AttemptStats.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String, _ query: Svix.API.App.Endpoint.AttemptStats.Request.GetQuery) async throws(Svix.Failure) -> Svix.EndpointAttemptStats
        }
    }
}

extension Svix.API.App.Endpoint.AttemptStats: HTTP.Interface {}

extension Svix.API.App.Endpoint.AttemptStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "attempt-stats"
        HTTP.Query.form(Svix.API.App.Endpoint.AttemptStats.Request.GetQuery.self)
    }
}

extension Svix.API.App.Endpoint.AttemptStats {
    public enum Request {}
}

extension Svix.API.App.Endpoint.AttemptStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: String?
        public var until: String?

        public init(since: String? = nil, until: String? = nil) {
            self.since = since
            self.until = until
        }
    }
}
