public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.Events.Request.GetQuery) async throws(Svix.Failure) -> Svix.MessageEventsOut
        }
    }
}

extension Svix.API.Events: HTTP.Interface {}

extension Svix.API.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/events"
        HTTP.Query.form(Svix.API.Events.Request.GetQuery.self)
    }
}

extension Svix.API.Events {
    public enum Request {}
}

extension Svix.API.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var eventTypes: [String]?
        public var channels: [String]?
        public var after: String?

        public init(limit: Int64? = nil, iterator: String? = nil, eventTypes: [String]? = nil, channels: [String]? = nil, after: String? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.eventTypes = eventTypes
            self.channels = channels
            self.after = after
        }
    }
}
