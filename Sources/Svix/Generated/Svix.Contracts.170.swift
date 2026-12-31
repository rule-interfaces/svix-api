import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct AutoConfig: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var autoConfig: Svix.Path.AppStep.EndpointStep.AutoConfig { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.AutoConfig {
    public func get() async throws(Svix.Failure) -> Svix.AutoConfigCensoredOut { try await self.contract.app.endpoint.autoConfig.get(appId: self.appId, endpointId: self.endpointId) }

    public func replace(endpoint: Svix.EndpointIn? = nil, sink: Svix.AutoConfigSinkType? = nil) async throws(Svix.Failure) -> Svix.EndpointOut {
        try await self.contract.app.endpoint.autoConfig.replace(appId: self.appId, endpointId: self.endpointId, SvixContracts1.App.Endpoint.AutoConfig.Request.Replace(endpoint: endpoint, sink: sink))
    }
}
