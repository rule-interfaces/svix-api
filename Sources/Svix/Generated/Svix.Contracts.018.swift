public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Auth.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sink: Sink.Interface, Sendable {
        public protocol Interface {
            var poller: Svix.API.Auth.Stream.Sink.Poller { get }
        }
    }
}

extension Svix.API.Auth.Stream.Sink: HTTP.Interface {}
