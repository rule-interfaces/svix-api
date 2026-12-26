import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Secret: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var secret: Svix.Path.AppStep.EndpointStep.Secret { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Secret {
    public func get() async throws(Svix.Failure) -> Svix.EndpointSecretOut { try await self.contract.app.endpoint.secret.get(appId: self.appId, endpointId: self.endpointId) }
}
