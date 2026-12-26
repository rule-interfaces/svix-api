public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollingEndpoint: PollingEndpoint.Interface, Sendable {
        public protocol Interface {
            var token: SvixContracts1.App.Destination.PollingEndpoint.Token { get }
        }
    }
}

extension SvixContracts1.App.Destination.PollingEndpoint: HTTP.Interface {}
