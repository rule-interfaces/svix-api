public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Svix.API.App.Msg.Attempt {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func delete(appId: String, msgId: String, attemptId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.Msg.Attempt.Content: HTTP.Interface {}

extension Svix.API.App.Msg.Attempt.Content.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "attempt"
        \.attemptId
        "content"
    }
}
