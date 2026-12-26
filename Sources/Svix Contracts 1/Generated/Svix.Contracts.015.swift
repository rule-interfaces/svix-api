public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            var mcpToken: SvixContracts1.Auth.Dashboard.McpToken { get }
            var mcpOauth: SvixContracts1.Auth.Dashboard.McpOauth { get }
        }
    }
}

extension SvixContracts1.Auth.Dashboard: HTTP.Interface {}
