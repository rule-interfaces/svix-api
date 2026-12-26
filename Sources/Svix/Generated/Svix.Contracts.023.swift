import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Dashboard.McpOauth {
    public struct GrantStep: Sendable {
        package let contract: SvixContracts.API
        package let grantId: String
    }
}

extension Svix.Path.Auth.Dashboard.McpOauth {
    public func grant(_ grantId: String) -> Svix.Path.Auth.Dashboard.McpOauth.GrantStep { .init(contract: contract, grantId: grantId) }
}

extension Svix.Path.Auth.Dashboard.McpOauth.GrantStep {
    public func delete() async throws(Svix.Failure) { try await self.contract.auth.dashboard.mcpOauth.grant.delete(grantId: self.grantId) }
}
