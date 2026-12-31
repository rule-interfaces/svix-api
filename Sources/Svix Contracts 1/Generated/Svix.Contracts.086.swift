public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts1.App.Integration.Key.Rotate { get }
        }
    }
}

extension SvixContracts1.App.Integration.Key: HTTP.Interface {}
