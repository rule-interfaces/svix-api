import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Mtls: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var mtls: Svix.Path.AppStep.EndpointStep.Mtls { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Mtls {
    public func get() async throws(Svix.Failure) -> Svix.EndpointMtlsOut { try await self.contract.app.endpoint.mtls.get(appId: self.appId, endpointId: self.endpointId) }

    public func replace(identity: String) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.mtls.replace(appId: self.appId, endpointId: self.endpointId, SvixContracts1.App.Endpoint.Mtls.Request.Replace(identity: identity))
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.endpoint.mtls.delete(appId: self.appId, endpointId: self.endpointId) }
}
