public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poller: Poller.Interface, Sendable {
        public protocol Interface {
            var consumer: Svix.API.App.Poller.Consumer { get }
            func get(appId: String, sinkId: String, _ query: Svix.API.App.Poller.Request.GetQuery) async throws(Svix.Failure) -> Svix.PollingEndpointOut
        }
    }
}

extension Svix.API.App.Poller: HTTP.Interface {}

extension Svix.API.App.Poller.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "poller"
        \.sinkId
        HTTP.Query.form(Svix.API.App.Poller.Request.GetQuery.self)
    }
}

extension Svix.API.App.Poller {
    public enum Request {}
}

extension Svix.API.App.Poller.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var eventType: String?
        public var channel: String?
        public var after: String?

        public init(limit: Int64? = nil, iterator: String? = nil, eventType: String? = nil, channel: String? = nil, after: String? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.eventType = eventType
            self.channel = channel
            self.after = after
        }
    }
}
