public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.McpEvents {
    public struct Subscribe: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.McpEvents {
    public var subscribe: Svix.Path.AppStep.McpEvents.Subscribe { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.McpEvents.Subscribe {
    public func create(
        _ headers: SvixContracts1.App.McpEvents.Subscribe.Request.CreateHeaders,
        _ request: SvixContracts1.App.McpEvents.Subscribe.Request.Create
    ) async throws(Svix.Failure) -> Svix.McpEventsSubscribeOut {
        try await self.contract.app.mcpEvents.subscribe.create(appId: self.appId, headers, request)
    }
}
