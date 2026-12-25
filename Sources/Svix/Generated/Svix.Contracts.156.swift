public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Msg: Msg.Interface, Sendable {
        public protocol Interface {
            var broadcast: Svix.API.Msg.Broadcast { get }
        }
    }
}

extension Svix.API.Msg: HTTP.Interface {}
