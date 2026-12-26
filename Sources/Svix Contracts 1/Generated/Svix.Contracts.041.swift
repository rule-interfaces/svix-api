public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var countActive: SvixContracts1.App.Stats.CountActive { get }
            var attempts: SvixContracts1.App.Stats.Attempts { get }
        }
    }
}

extension SvixContracts1.App.Stats: HTTP.Interface {}
