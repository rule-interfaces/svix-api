public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Auth.Dashboard {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpOauth: McpOauth.Interface, Sendable {
        public protocol Interface {
            var client: Svix.API.Auth.Dashboard.McpOauth.Client { get }
            var consent: Svix.API.Auth.Dashboard.McpOauth.Consent { get }
            var grant: Svix.API.Auth.Dashboard.McpOauth.Grant { get }
        }
    }
}

extension Svix.API.Auth.Dashboard.McpOauth: HTTP.Interface {}

extension Svix.API.Auth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            var mcpToken: Svix.API.Auth.Dashboard.McpToken { get }
            var mcpOauth: Svix.API.Auth.Dashboard.McpOauth { get }
        }
    }
}

extension Svix.API.Auth.Dashboard: HTTP.Interface {}
