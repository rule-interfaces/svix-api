import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.OperationalWebhook.EndpointStep {
    public struct Headers: Sendable {
        package let contract: SvixContracts.API
        package let endpointId: String
    }
}

extension Svix.Path.OperationalWebhook.EndpointStep {
    public var headers: Svix.Path.OperationalWebhook.EndpointStep.Headers { .init(contract: contract, endpointId: endpointId) }
}

extension Svix.Path.OperationalWebhook.EndpointStep.Headers {
    public func get() async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointHeadersOut { try await self.contract.operationalWebhook.endpoint.headers.get(endpointId: self.endpointId) }

    public func replace(headers: [String: String]) async throws(Svix.Failure) {
        try await self.contract.operationalWebhook.endpoint.headers.replace(endpointId: self.endpointId, SvixContracts2.OperationalWebhook.Endpoint.Headers.Request.Replace(headers: headers))
    }
}
