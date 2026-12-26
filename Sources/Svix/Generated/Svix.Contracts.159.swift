import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Transformation: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var transformation: Svix.Path.AppStep.EndpointStep.Transformation { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Transformation {
    public func get() async throws(Svix.Failure) -> Svix.EndpointTransformationOut { try await self.contract.app.endpoint.transformation.get(appId: self.appId, endpointId: self.endpointId) }

    public func update(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.transformation.update(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Transformation.Request.Update(code: code, enabled: enabled, variables: variables)
        )
    }
}
