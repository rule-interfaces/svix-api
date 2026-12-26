public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var count: SvixContracts2.Stats.Endpoint.Count { get }
        }
    }
}

extension SvixContracts2.Stats.Endpoint: HTTP.Interface {}
