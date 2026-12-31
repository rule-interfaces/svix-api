public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollingEndpoint: PollingEndpoint.Interface, Sendable {
        public protocol Interface {
            var consumer: SvixContracts2.Stream.PollingEndpoint.Consumer { get }
        }
    }
}

extension SvixContracts2.Stream.PollingEndpoint: HTTP.Interface {}
