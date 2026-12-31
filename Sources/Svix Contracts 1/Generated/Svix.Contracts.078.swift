public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Msg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            var headers: SvixContracts1.App.Msg.Attempt.Headers { get }
            var content: SvixContracts1.App.Msg.Attempt.Content { get }
            func get(appId: String, msgId: String, attemptId: String, _ query: SvixContracts1.App.Msg.Attempt.Request.GetQuery) async throws(Svix.Failure) -> Svix.MessageAttemptOut
        }
    }
}

extension SvixContracts1.App.Msg.Attempt: HTTP.Interface {}

extension SvixContracts1.App.Msg.Attempt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "attempt"
        \.attemptId
        HTTP.Query.form(SvixContracts1.App.Msg.Attempt.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Msg.Attempt {
    public enum Request {}
}

extension SvixContracts1.App.Msg.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandedStatuses: Bool?

        public init(expandedStatuses: Bool? = nil) {
            self.expandedStatuses = expandedStatuses
        }
    }
}
