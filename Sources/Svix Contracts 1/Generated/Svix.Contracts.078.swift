public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Svix_Types

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: SvixContracts1.App.Events.Request.GetQuery) async throws(Svix.Failure) -> Svix.MessageEventsOut
        }
    }
}

extension SvixContracts1.App.Events: HTTP.Interface {}

extension SvixContracts1.App.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "events"
        HTTP.Query.form(SvixContracts1.App.Events.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Events {
    public enum Request {}
}

extension SvixContracts1.App.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var eventTypes: [String]?
        public var channels: [String]?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(limit: UInt64? = nil, iterator: String? = nil, eventTypes: [String]? = nil, channels: [String]? = nil, after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.eventTypes = eventTypes
            self.channels = channels
            self.after = after
        }
    }
}
