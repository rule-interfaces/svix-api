public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Msg.Attempt {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Headers: Headers.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, msgId: String, attemptId: String) async throws(Svix.Failure) -> Svix.MessageAttemptHeadersOut
        }
    }
}

extension SvixContracts1.App.Msg.Attempt.Headers: HTTP.Interface {}

extension SvixContracts1.App.Msg.Attempt.Headers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "attempt"
        \.attemptId
        "headers"
    }
}
