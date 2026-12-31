import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Ca: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var ca: Svix.Path.AppStep.EndpointStep.Ca { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Ca {
    public func get() async throws(Svix.Failure) -> Svix.EndpointServerCaOut { try await self.contract.app.endpoint.ca.get(appId: self.appId, endpointId: self.endpointId) }

    public func replace(cert: String? = nil) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.ca.replace(appId: self.appId, endpointId: self.endpointId, SvixContracts1.App.Endpoint.Ca.Request.Replace(cert: cert))
    }
}
