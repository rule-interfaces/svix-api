public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Destination {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(
                appId: String,
                destinationId: String,
                _ query: Svix.API.App.Destination.Attempt.Request.GetAppIdDestinationIdQueryQuery
            ) async throws(Svix.Failure) -> Svix.ListResponseDestinationAttemptOut
            func get(appId: String, destinationId: String, attemptId: String) async throws(Svix.Failure) -> Svix.DestinationAttemptOut
        }
    }
}

extension Svix.API.App.Destination.Attempt: HTTP.Interface {}

extension Svix.API.App.Destination.Attempt.GetAppIdDestinationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "attempt"
        HTTP.Query.form(Svix.API.App.Destination.Attempt.Request.GetAppIdDestinationIdQueryQuery.self)
    }
}

extension Svix.API.App.Destination.Attempt.GetAppIdDestinationIdAttemptId: HTTP.Operation {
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

extension Svix.API.App.Destination.Attempt {
    public enum Request {}
}

extension Svix.API.App.Destination.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdDestinationIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var status: Int64?
        public var before: String?
        public var after: String?
        public var withContent: Bool?

        public init(limit: Int64? = nil, iterator: String? = nil, status: Int64? = nil, before: String? = nil, after: String? = nil, withContent: Bool? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.status = status
            self.before = before
            self.after = after
            self.withContent = withContent
        }
    }
}
