public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep.Secret {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.Secret {
    public var rotate: Svix.Path.AppStep.EndpointStep.Secret.Rotate { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Secret.Rotate {
    public func create(
        _ headers: SvixContracts1.App.Endpoint.Secret.Rotate.Request.CreateHeaders,
        _ request: SvixContracts1.App.Endpoint.Secret.Rotate.Request.Create
    ) async throws(Svix.Failure) -> Svix.EndpointSecretOut {
        try await self.contract.app.endpoint.secret.rotate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
    }
}
