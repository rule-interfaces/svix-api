import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep.Secret {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep.Secret {
    public var rotate: Svix.Path.AppStep.DestinationStep.Secret.Rotate { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.Secret.Rotate {
    public func create(key: String? = nil, gracePeriodSeconds: UInt32? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.DestinationSecretRotateOut {
        try await self.contract.app.destination.secret.rotate.create(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Secret.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Destination.Secret.Rotate.Request.Create(key: key, gracePeriodSeconds: gracePeriodSeconds)
        )
    }
}
