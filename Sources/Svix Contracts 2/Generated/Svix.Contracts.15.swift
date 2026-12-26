public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var eventTypes: SvixContracts2.Stats.Usage.EventTypes { get }
            var app: SvixContracts2.Stats.Usage.App { get }
        }
    }
}

extension SvixContracts2.Stats.Usage: HTTP.Interface {}
