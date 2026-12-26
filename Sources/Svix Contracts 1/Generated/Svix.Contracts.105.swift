public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inbound: Inbound.Interface, Sendable {
        public protocol Interface {
            var rotateUrl: SvixContracts1.App.Inbound.RotateUrl { get }
        }
    }
}

extension SvixContracts1.App.Inbound: HTTP.Interface {}
