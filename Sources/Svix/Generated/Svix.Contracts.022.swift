import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Dashboard.McpOauth {
    public struct ClientStep: Sendable {
        package let contract: SvixContracts.API
        package let clientId: String
    }
}

extension Svix.Path.Auth.Dashboard.McpOauth {
    public func client(_ clientId: String) -> Svix.Path.Auth.Dashboard.McpOauth.ClientStep { .init(contract: contract, clientId: clientId) }
}

extension Svix.Path.Auth.Dashboard.McpOauth.ClientStep {
    public func get() async throws(Svix.Failure) -> Svix.McpOAuthClientOut { try await self.contract.auth.dashboard.mcpOauth.client.get(clientId: self.clientId) }
}
