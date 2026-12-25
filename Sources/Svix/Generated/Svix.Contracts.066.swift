public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, msgId: String) async throws(Svix.Failure) -> Svix.MessageRawPayloadOut
        }
    }
}

extension Svix.API.App.Msg.Raw: HTTP.Interface {}

extension Svix.API.App.Msg.Raw.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "msg"
        \.msgId
        "raw"
    }
}
