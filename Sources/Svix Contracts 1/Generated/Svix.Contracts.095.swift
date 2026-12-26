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

extension SvixContracts1.App.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(
                appId: String,
                destinationId: String,
                _ query: SvixContracts1.App.Destination.Attempt.Request.GetAppIdDestinationIdQuery
            ) async throws(Svix.Failure) -> Svix.ListResponseDestinationAttemptOut
            func get(appId: String, destinationId: String, attemptId: String) async throws(Svix.Failure) -> Svix.DestinationAttemptOut
        }
    }
}

extension SvixContracts1.App.Destination.Attempt: HTTP.Interface {}

extension SvixContracts1.App.Destination.Attempt.GetAppIdDestinationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "attempt"
        HTTP.Query.form(SvixContracts1.App.Destination.Attempt.Request.GetAppIdDestinationIdQuery.self)
    }
}

extension SvixContracts1.App.Destination.Attempt.GetAppIdDestinationIdAttemptId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "attempt"
        \.attemptId
    }
}

extension SvixContracts1.App.Destination.Attempt {
    public enum Request {}
}

extension SvixContracts1.App.Destination.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdDestinationIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var status: Int64?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var withContent: Bool?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            status: Int64? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withContent: Bool? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.status = status
            self.before = before
            self.after = after
            self.withContent = withContent
        }
    }
}
