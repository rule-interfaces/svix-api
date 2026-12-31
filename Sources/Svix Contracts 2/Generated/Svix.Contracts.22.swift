public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var ep: SvixContracts2.Stats.App.Ep { get }
            var attempt: SvixContracts2.Stats.App.Attempt { get }
        }
    }
}

extension SvixContracts2.Stats.App: HTTP.Interface {}
