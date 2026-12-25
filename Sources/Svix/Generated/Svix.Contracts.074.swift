public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Attempt {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var count: Svix.API.App.Attempt.Endpoint.Count { get }
            func get(appId: String, endpointId: String, _ query: Svix.API.App.Attempt.Endpoint.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseMessageAttemptOut
        }
    }
}

extension Svix.API.App.Attempt.Endpoint: HTTP.Interface {}

extension Svix.API.App.Attempt.Endpoint.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "attempt/endpoint"
        \.endpointId
        HTTP.Query.form(Svix.API.App.Attempt.Endpoint.Request.GetQuery.self)
    }
}

extension Svix.API.App.Attempt.Endpoint {
    public enum Request {}
}

extension Svix.API.App.Attempt.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var status: Int64?
        public var statusCodeClass: Int64?
        public var channel: String?
        public var tag: String?
        public var before: String?
        public var after: String?
        public var withContent: Bool?
        public var withMsg: Bool?
        public var expandedStatuses: Bool?
        public var eventTypes: [String]?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            status: Int64? = nil,
            statusCodeClass: Int64? = nil,
            channel: String? = nil,
            tag: String? = nil,
            before: String? = nil,
            after: String? = nil,
            withContent: Bool? = nil,
            withMsg: Bool? = nil,
            expandedStatuses: Bool? = nil,
            eventTypes: [String]? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.status = status
            self.statusCodeClass = statusCodeClass
            self.channel = channel
            self.tag = tag
            self.before = before
            self.after = after
            self.withContent = withContent
            self.withMsg = withMsg
            self.expandedStatuses = expandedStatuses
            self.eventTypes = eventTypes
        }
    }
}
