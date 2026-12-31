public import JSON
import Svix_Contracts_1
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
        name: String,
        delivery: Svix.McpEventsUnsubscribeDeliveryIn,
        arguments: JSON? = nil,
        terminate: Svix.McpEventsErrorIn? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.McpEventsUnsubscribeOut {
        try await self.contract.app.mcpEvents.unsubscribe.create(
            appId: self.appId,
            SvixContracts1.App.McpEvents.Unsubscribe.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.McpEvents.Unsubscribe.Request.Create(name: name, delivery: delivery, arguments: arguments, terminate: terminate)
        )
    }
}
