public import Svix_Contracts_1
public import Svix_Types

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

    public func create(
        _ headers: SvixContracts1.Auth.Dashboard.McpToken.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.Dashboard.McpToken.Request.Create
    ) async throws(Svix.Failure) -> Svix.CreateMcpTokenOut {
        try await self.contract.auth.dashboard.mcpToken.create(headers, request)
    }
}
