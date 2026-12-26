public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App.Msg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Precheck: Precheck.Interface, Sendable {
        public protocol Interface {
            var active: SvixContracts1.App.Msg.Precheck.Active { get }
        }
    }
}

extension SvixContracts1.App.Msg.Precheck: HTTP.Interface {}
