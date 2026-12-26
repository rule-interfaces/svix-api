public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollingEndpoint: PollingEndpoint.Interface, Sendable {
        public protocol Interface {
            var consumer: SvixContracts1.App.PollingEndpoint.Consumer { get }
        }
    }
}

extension SvixContracts1.App.PollingEndpoint: HTTP.Interface {}
