import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Integ.Key {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let integId: String
    }
}

extension Svix.Path.AppStep.Integ.Key {
    public var rotate: Svix.Path.AppStep.Integ.Key.Rotate { .init(contract: contract, appId: appId, integId: integId) }
}

extension Svix.Path.AppStep.Integ.Key.Rotate {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.IntegrationKeyOut {
        try await self.contract.app.integration.key.rotate.create(
            appId: self.appId,
            integId: self.integId,
            SvixContracts1.App.Integration.Key.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
