public import Svix_Contracts_1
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
    public func create(
        _ headers: SvixContracts1.App.Destination.Secret.Rotate.Request.CreateHeaders,
        _ request: SvixContracts1.App.Destination.Secret.Rotate.Request.Create
    ) async throws(Svix.Failure) -> Svix.DestinationSecretRotateOut {
        try await self.contract.app.destination.secret.rotate.create(appId: self.appId, destinationId: self.destinationId, headers, request)
    }
}
