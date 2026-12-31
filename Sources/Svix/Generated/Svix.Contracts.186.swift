import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct AutoconfigStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let autoconfigId: String
    }
}

extension Svix.Path.AppStep {
    public func autoconfig(_ autoconfigId: String) -> Svix.Path.AppStep.AutoconfigStep { .init(contract: contract, appId: appId, autoconfigId: autoconfigId) }
}

extension Svix.Path.AppStep.AutoconfigStep {
    public func get() async throws(Svix.Failure) -> Svix.AutoConfigSubscriptionOut { try await self.contract.app.autoconfig.get(appId: self.appId, autoconfigId: self.autoconfigId) }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.autoconfig.delete(appId: self.appId, autoconfigId: self.autoconfigId) }

    public func rotate(signingSecret: Svix.EndpointSecretRotateIn? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.AutoConfigOut {
        try await self.contract.app.autoconfig.rotate(
            appId: self.appId,
            autoconfigId: self.autoconfigId,
            SvixContracts1.App.Autoconfig.Request.RotateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Autoconfig.Request.Rotate(signingSecret: signingSecret)
        )
    }
}
