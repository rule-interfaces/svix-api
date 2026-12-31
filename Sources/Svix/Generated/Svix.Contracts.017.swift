public import Svix_Contracts_1

extension Svix.Path.Auth.Dashboard {
    public struct McpToken: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.Dashboard {
    public var mcpToken: Svix.Path.Auth.Dashboard.McpToken { .init(contract: contract) }
}

extension Svix.Path.Auth.Dashboard.McpToken {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Auth.Dashboard.McpToken.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseMcpTokenOut {
        try await self.contract.auth.dashboard.mcpToken.get(SvixContracts1.Auth.Dashboard.McpToken.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(expiry: UInt64? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.CreateMcpTokenOut {
        try await self.contract.auth.dashboard.mcpToken.create(
            SvixContracts1.Auth.Dashboard.McpToken.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.Dashboard.McpToken.Request.Create(expiry: expiry)
        )
    }
}
