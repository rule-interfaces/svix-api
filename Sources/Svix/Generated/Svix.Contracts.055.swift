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
    public struct Msg: Msg.Interface, Sendable {
        public protocol Interface {
            var testAttempt: Svix.API.App.Endpoint.Msg.TestAttempt { get }
            func get(appId: String, endpointId: String, _ query: Svix.API.App.Endpoint.Msg.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseEndpointMessageOut
        }
    }
}

extension Svix.API.App.Endpoint.Msg: HTTP.Interface {}

extension Svix.API.App.Endpoint.Msg.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "msg"
        HTTP.Query.form(Svix.API.App.Endpoint.Msg.Request.GetQuery.self)
    }
}

extension Svix.API.App.Endpoint.Msg {
    public enum Request {}
}

extension Svix.API.App.Endpoint.Msg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var channel: String?
        public var tag: String?
        public var status: Int64?
        public var before: String?
        public var after: String?
        public var withContent: Bool?
        public var expandedStatuses: Bool?
        public var eventTypes: [String]?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            channel: String? = nil,
            tag: String? = nil,
            status: Int64? = nil,
            before: String? = nil,
            after: String? = nil,
            withContent: Bool? = nil,
            expandedStatuses: Bool? = nil,
            eventTypes: [String]? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.channel = channel
            self.tag = tag
            self.status = status
            self.before = before
            self.after = after
            self.withContent = withContent
            self.expandedStatuses = expandedStatuses
            self.eventTypes = eventTypes
        }
    }
}
