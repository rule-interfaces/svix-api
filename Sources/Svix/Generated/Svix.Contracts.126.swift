public import JSON
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.McpEvents.Poll {
    public struct Unsubscribe: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.McpEvents.Poll {
    public var unsubscribe: Svix.Path.AppStep.McpEvents.Poll.Unsubscribe { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.McpEvents.Poll.Unsubscribe {
    public func create(name: String, arguments: JSON? = nil, subscriber: String? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.app.mcpEvents.poll.unsubscribe.create(
            appId: self.appId,
            SvixContracts1.App.McpEvents.Poll.Unsubscribe.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.McpEvents.Poll.Unsubscribe.Request.Create(name: name, arguments: arguments, subscriber: subscriber)
        )
    }
}
