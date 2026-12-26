public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpEvents: McpEvents.Interface, Sendable {
        public protocol Interface {
            var subscribe: SvixContracts1.App.McpEvents.Subscribe { get }
            var unsubscribe: SvixContracts1.App.McpEvents.Unsubscribe { get }
        }
    }
}

extension SvixContracts1.App.McpEvents: HTTP.Interface {}
