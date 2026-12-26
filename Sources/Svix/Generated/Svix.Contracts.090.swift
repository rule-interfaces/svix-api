import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.OperationalWebhook.EndpointStep {
    public struct Secret: Sendable {
        package let contract: SvixContracts.API
        package let endpointId: String
    }
}

extension Svix.Path.OperationalWebhook.EndpointStep {
    public var secret: Svix.Path.OperationalWebhook.EndpointStep.Secret { .init(contract: contract, endpointId: endpointId) }
}

extension Svix.Path.OperationalWebhook.EndpointStep.Secret {
    public func get() async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointSecretOut { try await self.contract.operationalWebhook.endpoint.secret.get(endpointId: self.endpointId) }
}
