import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Headers: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var headers: Svix.Path.AppStep.EndpointStep.Headers { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Headers {
    public func get() async throws(Svix.Failure) -> Svix.EndpointHeadersOut { try await self.contract.app.endpoint.headers.get(appId: self.appId, endpointId: self.endpointId) }

    public func replace(headers: [String: String]) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.headers.replace(appId: self.appId, endpointId: self.endpointId, SvixContracts1.App.Endpoint.Headers.Request.Replace(headers: headers))
    }

    public func update(headers: [String: String?], deleteHeaders: [String]? = nil) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.headers.update(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Headers.Request.Update(headers: headers, deleteHeaders: deleteHeaders)
        )
    }
}
