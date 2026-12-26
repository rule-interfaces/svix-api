public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep.Transformation {
    public struct Simulate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.Transformation {
    public var simulate: Svix.Path.AppStep.EndpointStep.Transformation.Simulate { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Transformation.Simulate {
    public func create(
        _ headers: SvixContracts1.App.Endpoint.Transformation.Simulate.Request.CreateHeaders,
        _ request: SvixContracts1.App.Endpoint.Transformation.Simulate.Request.Create
    ) async throws(Svix.Failure) -> Svix.TransformationSimulateOut {
        try await self.contract.app.endpoint.transformation.simulate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
    }
}
