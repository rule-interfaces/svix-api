public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Auth.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpOauth: McpOauth.Interface, Sendable {
        public protocol Interface {
            var client: SvixContracts1.Auth.Dashboard.McpOauth.Client { get }
            var consent: SvixContracts1.Auth.Dashboard.McpOauth.Consent { get }
            var grant: SvixContracts1.Auth.Dashboard.McpOauth.Grant { get }
        }
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth: HTTP.Interface {}
