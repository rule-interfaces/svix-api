public import JSON
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.McpEvents {
    public struct Poll: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.McpEvents {
    public var poll: Svix.Path.AppStep.McpEvents.Poll { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.McpEvents.Poll {
    public func create(
        name: String,
        arguments: JSON? = nil,
        cursor: String? = nil,
        maxAgeMs: UInt64? = nil,
        maxEvents: Int64? = nil,
        subscriber: String? = nil,
        ttlMs: UInt64? = nil,
        channels: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.McpEventsPollOut {
        try await self.contract.app.mcpEvents.poll.create(
            appId: self.appId,
            SvixContracts1.App.McpEvents.Poll.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.McpEvents.Poll.Request.Create(
                name: name,
                arguments: arguments,
                cursor: cursor,
                maxAgeMs: maxAgeMs,
                maxEvents: maxEvents,
                subscriber: subscriber,
                ttlMs: ttlMs,
                channels: channels
            )
        )
    }
}
