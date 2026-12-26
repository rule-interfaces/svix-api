public import Svix_Contracts_2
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
    public func create(
        _ headers: SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders,
        _ request: SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Request.Create
    ) async throws(Svix.Failure) {
        try await self.contract.operationalWebhook.endpoint.secret.rotate.create(endpointId: self.endpointId, headers, request)
    }
}
