public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            var endpoint: SvixContracts1.App.Attempt.Endpoint { get }
            var msg: SvixContracts1.App.Attempt.Msg { get }
        }
    }
}

extension SvixContracts1.App.Attempt: HTTP.Interface {}
