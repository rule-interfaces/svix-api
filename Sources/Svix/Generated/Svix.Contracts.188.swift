import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct Secret: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public var secret: Svix.Path.AppStep.DestinationStep.Secret { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.Secret {
    public func get() async throws(Svix.Failure) -> Svix.DestinationSecretOut { try await self.contract.app.destination.secret.get(appId: self.appId, destinationId: self.destinationId) }
}
