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

extension SvixContracts1.App.Attempt {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var count: SvixContracts1.App.Attempt.Endpoint.Count { get }
            func get(appId: String, endpointId: String, _ query: SvixContracts1.App.Attempt.Endpoint.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseMessageAttemptOut
        }
    }
}

extension SvixContracts1.App.Attempt.Endpoint: HTTP.Interface {}

extension SvixContracts1.App.Attempt.Endpoint.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "attempt/endpoint"
        \.endpointId
        HTTP.Query.form(SvixContracts1.App.Attempt.Endpoint.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Attempt.Endpoint {
    public enum Request {}
}

extension SvixContracts1.App.Attempt.Endpoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var status: Int64?
        public var statusCodeClass: Int64?
        public var channel: String?
        public var tag: String?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var withContent: Bool?
        public var withMsg: Bool?
        public var expandedStatuses: Bool?
        public var eventTypes: [String]?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            status: Int64? = nil,
            statusCodeClass: Int64? = nil,
            channel: String? = nil,
            tag: String? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
