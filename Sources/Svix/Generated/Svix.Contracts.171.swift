import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep.AutoConfig {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.AutoConfig {
    public var rotate: Svix.Path.AppStep.EndpointStep.AutoConfig.Rotate { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.AutoConfig.Rotate {
    public func create(signingSecret: Svix.EndpointSecretRotateIn? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.AutoConfigV1Out {
        try await self.contract.app.endpoint.autoConfig.rotate.create(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.AutoConfig.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.AutoConfig.Rotate.Request.Create(signingSecret: signingSecret)
        )
    }
}
