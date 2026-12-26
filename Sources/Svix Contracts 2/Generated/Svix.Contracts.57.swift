public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Msg: Msg.Interface, Sendable {
        public protocol Interface {
            var broadcast: SvixContracts2.Msg.Broadcast { get }
        }
    }
}

extension SvixContracts2.Msg: HTTP.Interface {}
