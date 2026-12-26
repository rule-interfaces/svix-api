public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OperationalWebhook: OperationalWebhook.Interface, Sendable {
        public protocol Interface {
            var endpoint: SvixContracts2.OperationalWebhook.Endpoint { get }
        }
    }
}

extension SvixContracts2.OperationalWebhook: HTTP.Interface {}
