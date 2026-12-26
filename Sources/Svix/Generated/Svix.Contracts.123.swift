public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.McpEvents {
    public struct Unsubscribe: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.McpEvents {
    public var unsubscribe: Svix.Path.AppStep.McpEvents.Unsubscribe { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.McpEvents.Unsubscribe {
    public func create(
        _ headers: SvixContracts1.App.McpEvents.Unsubscribe.Request.CreateHeaders,
        _ request: SvixContracts1.App.McpEvents.Unsubscribe.Request.Create
    ) async throws(Svix.Failure) -> Svix.McpEventsUnsubscribeOut {
        try await self.contract.app.mcpEvents.unsubscribe.create(appId: self.appId, headers, request)
    }
}
