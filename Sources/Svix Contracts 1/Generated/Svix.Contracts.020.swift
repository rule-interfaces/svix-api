public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Auth.Stream.Sink {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poller: Poller.Interface, Sendable {
        public protocol Interface {
            var token: SvixContracts1.Auth.Stream.Sink.Poller.Token { get }
        }
    }
}

extension SvixContracts1.Auth.Stream.Sink.Poller: HTTP.Interface {}
