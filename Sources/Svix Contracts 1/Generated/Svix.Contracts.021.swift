public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Auth.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sink: Sink.Interface, Sendable {
        public protocol Interface {
            var poller: SvixContracts1.Auth.Stream.Sink.Poller { get }
        }
    }
}

extension SvixContracts1.Auth.Stream.Sink: HTTP.Interface {}
