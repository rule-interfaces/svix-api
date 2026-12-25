public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Auth.Dashboard.McpOauth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Client: Client.Interface, Sendable {
        public protocol Interface {
            func get(clientId: String) async throws(Svix.Failure) -> Svix.McpOAuthClientOut
        }
    }
}

extension Svix.API.Auth.Dashboard.McpOauth.Client: HTTP.Interface {}

extension Svix.API.Auth.Dashboard.McpOauth.Client.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/dashboard/mcp-oauth/client"
        \.clientId
    }
}
