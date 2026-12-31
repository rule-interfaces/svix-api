import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.OperationalWebhook.EndpointStep.Secret {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let endpointId: String
    }
}

extension Svix.Path.OperationalWebhook.EndpointStep.Secret {
    public var rotate: Svix.Path.OperationalWebhook.EndpointStep.Secret.Rotate { .init(contract: contract, endpointId: endpointId) }
}

extension Svix.Path.OperationalWebhook.EndpointStep.Secret.Rotate {
    public func create(key: String? = nil, gracePeriodSeconds: UInt32? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.operationalWebhook.endpoint.secret.rotate.create(
            endpointId: self.endpointId,
            SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.Create(key: key, gracePeriodSeconds: gracePeriodSeconds)
        )
    }
}
