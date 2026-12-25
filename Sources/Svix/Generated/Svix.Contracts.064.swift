import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(appId: String, _ request: Svix.API.App.Msg.Search.Request.Create) async throws(Svix.Failure) -> Svix.ListResponseMessageOut
        }
    }
}

extension Svix.API.App.Msg.Search: HTTP.Interface {}

extension Svix.API.App.Msg.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg/search"
        HTTP.Body.json(Svix.API.App.Msg.Search.Request.Create.self)
    }
}

extension Svix.API.App.Msg.Search {
    public enum Request {}
}

extension Svix.API.App.Msg.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var channel: String?
        public var before: String?
        public var after: String?
        @Named("withContent")
        public var withContent: Bool?
        public var tag: String?
        @Named("eventTypes")
        public var eventTypes: [String]?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            channel: String? = nil,
            before: String? = nil,
            after: String? = nil,
            withContent: Bool? = nil,
            tag: String? = nil,
            eventTypes: [String]? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.channel = channel
            self.before = before
            self.after = after
            self.withContent = withContent
            self.tag = tag
            self.eventTypes = eventTypes
        }
    }
}
