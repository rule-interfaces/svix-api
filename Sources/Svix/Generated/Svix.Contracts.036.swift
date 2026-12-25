public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: Svix.API.App.Stats.Attempts.Request.GetQuery) async throws(Svix.Failure) -> Svix.AppAttemptStatsOut
        }
    }
}

extension Svix.API.App.Stats.Attempts: HTTP.Interface {}

extension Svix.API.App.Stats.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "stats/attempts"
        HTTP.Query.form(Svix.API.App.Stats.Attempts.Request.GetQuery.self)
    }
}

extension Svix.API.App.Stats.Attempts {
    public enum Request {}
}

extension Svix.API.App.Stats.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: String
        public var until: String
        public var eventTypes: [String]?

        public init(since: String, until: String, eventTypes: [String]? = nil) {
            self.since = since
            self.until = until
            self.eventTypes = eventTypes
        }
    }
}
