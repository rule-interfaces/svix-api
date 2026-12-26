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
    public struct Poller: Poller.Interface, Sendable {
        public protocol Interface {
            var consumer: SvixContracts1.App.Poller.Consumer { get }
            func get(appId: String, sinkId: String, _ query: SvixContracts1.App.Poller.Request.GetQuery) async throws(Svix.Failure) -> Svix.PollingEndpointOut
        }
    }
}

extension SvixContracts1.App.Poller: HTTP.Interface {}

extension SvixContracts1.App.Poller.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "poller"
        \.sinkId
        HTTP.Query.form(SvixContracts1.App.Poller.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Poller {
    public enum Request {}
}

extension SvixContracts1.App.Poller.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var eventType: String?
        public var channel: String?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(limit: UInt64? = nil, iterator: String? = nil, eventType: String? = nil, channel: String? = nil, after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.eventType = eventType
            self.channel = channel
            self.after = after
        }
    }
}
