public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Attempt.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String, _ query: Svix.API.App.Attempt.Endpoint.Count.Request.GetQuery) async throws(Svix.Failure) -> Svix.CountOut
        }
    }
}

extension Svix.API.App.Attempt.Endpoint.Count: HTTP.Interface {}

extension Svix.API.App.Attempt.Endpoint.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "attempt/endpoint"
        \.endpointId
        "count"
        HTTP.Query.form(Svix.API.App.Attempt.Endpoint.Count.Request.GetQuery.self)
    }
}

extension Svix.API.App.Attempt.Endpoint.Count {
    public enum Request {}
}

extension Svix.API.App.Attempt.Endpoint.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: Int64?
        public var statusCodeClass: Int64?
        public var channel: String?
        public var tag: String?
        public var before: String?
        public var after: String?
        public var eventTypes: [String]?

        public init(status: Int64? = nil, statusCodeClass: Int64? = nil, channel: String? = nil, tag: String? = nil, before: String? = nil, after: String? = nil, eventTypes: [String]? = nil) {
            self.status = status
            self.statusCodeClass = statusCodeClass
            self.channel = channel
            self.tag = tag
            self.before = before
            self.after = after
            self.eventTypes = eventTypes
        }
    }
}
