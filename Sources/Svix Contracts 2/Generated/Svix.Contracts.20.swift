public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stats.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ep: Ep.Interface, Sendable {
        public protocol Interface {
            var attempt: SvixContracts2.Stats.App.Ep.Attempt { get }
        }
    }
}

extension SvixContracts2.Stats.App.Ep: HTTP.Interface {}
