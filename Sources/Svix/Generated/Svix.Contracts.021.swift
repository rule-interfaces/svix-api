public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Dashboard.McpOauth {
    public struct Grant: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.Dashboard.McpOauth {
    public var grant: Svix.Path.Auth.Dashboard.McpOauth.Grant { .init(contract: contract) }
}

extension Svix.Path.Auth.Dashboard.McpOauth.Grant {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseMcpOAuthGrantOut {
        try await self.contract.auth.dashboard.mcpOauth.grant.get(SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }
}
