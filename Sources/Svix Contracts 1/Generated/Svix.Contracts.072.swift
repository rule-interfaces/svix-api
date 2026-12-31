public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Msg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(appId: String, _ request: SvixContracts1.App.Msg.Search.Request.Create) async throws(Svix.Failure) -> Svix.ListResponseMessageOut
        }
    }
}

extension SvixContracts1.App.Msg.Search: HTTP.Interface {}

extension SvixContracts1.App.Msg.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg/search"
        HTTP.Body.json(SvixContracts1.App.Msg.Search.Request.Create.self)
    }
}

extension SvixContracts1.App.Msg.Search {
    public enum Request {}
}

extension SvixContracts1.App.Msg.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var channel: String?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("withContent")
        public var withContent: Bool?
        public var tag: String?
        @Named("eventTypes")
        public var eventTypes: [String]?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            channel: String? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
