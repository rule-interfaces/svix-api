public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var usage: SvixContracts2.Stats.Usage { get }
            var endpoint: SvixContracts2.Stats.Endpoint { get }
            var app: SvixContracts2.Stats.App { get }
        }
    }
}

extension SvixContracts2.Stats: HTTP.Interface {}
