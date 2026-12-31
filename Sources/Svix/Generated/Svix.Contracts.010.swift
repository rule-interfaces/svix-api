public import Svix_Contracts_1

extension Svix.Path.Auth.App.Item {
    public struct McpToken: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Auth.App.Item {
    public var mcpToken: Svix.Path.Auth.App.Item.McpToken { .init(contract: contract, appId: appId) }
}

extension Svix.Path.Auth.App.Item.McpToken {
    public func get(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Auth.App.McpToken.Request.GetQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseMcpTokenOut {
        try await self.contract.auth.app.mcpToken.get(appId: self.appId, SvixContracts1.Auth.App.McpToken.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(expiry: UInt64? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.CreateMcpTokenOut {
        try await self.contract.auth.app.mcpToken.create(
            appId: self.appId,
            SvixContracts1.Auth.App.McpToken.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.App.McpToken.Request.Create(expiry: expiry)
        )
    }
}
