public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Precheck: Precheck.Interface, Sendable {
        public protocol Interface {
            var active: Svix.API.App.Msg.Precheck.Active { get }
        }
    }
}

extension Svix.API.App.Msg.Precheck: HTTP.Interface {}

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func delete(appId: String, msgId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.Msg.Content: HTTP.Interface {}

extension Svix.API.App.Msg.Content.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "content"
    }
}
