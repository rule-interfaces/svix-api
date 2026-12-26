public import Svix_Contracts_1
public import Svix_Types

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

    public func create(
        _ headers: SvixContracts1.Auth.App.McpToken.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.App.McpToken.Request.Create
    ) async throws(Svix.Failure) -> Svix.CreateMcpTokenOut {
        try await self.contract.auth.app.mcpToken.create(appId: self.appId, headers, request)
    }
}
