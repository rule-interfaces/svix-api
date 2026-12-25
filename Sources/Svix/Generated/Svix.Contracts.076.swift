public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            var endpoint: Svix.API.App.Attempt.Endpoint { get }
            var msg: Svix.API.App.Attempt.Msg { get }
        }
    }
}

extension Svix.API.App.Attempt: HTTP.Interface {}
