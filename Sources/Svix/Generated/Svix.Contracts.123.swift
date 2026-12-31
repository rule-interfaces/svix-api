public import JSON
public import Svix_Contracts_1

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
        name: String,
        delivery: Svix.McpEventsSubscribeDeliveryIn,
        arguments: JSON? = nil,
        ttlMs: UInt64? = nil,
        secretGracePeriodSeconds: UInt32? = nil,
        challengeMode: SvixContracts1.App.McpEvents.Subscribe.Request.Create.ChallengeMode? = nil,
        channels: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.McpEventsSubscribeOut {
        try await self.contract.app.mcpEvents.subscribe.create(
            appId: self.appId,
            SvixContracts1.App.McpEvents.Subscribe.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.McpEvents.Subscribe.Request.Create(
                name: name,
                delivery: delivery,
                arguments: arguments,
                ttlMs: ttlMs,
                secretGracePeriodSeconds: secretGracePeriodSeconds,
                challengeMode: challengeMode,
                channels: channels
            )
        )
    }
}
