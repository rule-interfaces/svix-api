public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            var headers: Svix.API.App.Msg.Attempt.Headers { get }
            var content: Svix.API.App.Msg.Attempt.Content { get }
            func get(appId: String, msgId: String, attemptId: String, _ query: Svix.API.App.Msg.Attempt.Request.GetQuery) async throws(Svix.Failure) -> Svix.MessageAttemptOut
        }
    }
}

extension Svix.API.App.Msg.Attempt: HTTP.Interface {}

extension Svix.API.App.Msg.Attempt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "attempt"
        \.attemptId
        HTTP.Query.form(Svix.API.App.Msg.Attempt.Request.GetQuery.self)
    }
}

extension Svix.API.App.Msg.Attempt {
    public enum Request {}
}

extension Svix.API.App.Msg.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandedStatuses: Bool?

        public init(expandedStatuses: Bool? = nil) {
            self.expandedStatuses = expandedStatuses
        }
    }
}
