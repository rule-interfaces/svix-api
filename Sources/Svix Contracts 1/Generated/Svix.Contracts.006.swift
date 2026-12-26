public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Auth.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poller: Poller.Interface, Sendable {
        public protocol Interface {
            var token: SvixContracts1.Auth.App.Poller.Token { get }
        }
    }
}

extension SvixContracts1.Auth.App.Poller: HTTP.Interface {}
