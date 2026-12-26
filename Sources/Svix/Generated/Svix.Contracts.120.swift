public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var endpoint: Svix.Path.AppStep.Endpoint { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Endpoint {
    public func get(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.App.Endpoint.Request.GetAppIdQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseEndpointOut {
        try await self.contract.app.endpoint.get(appId: self.appId, SvixContracts1.App.Endpoint.Request.GetAppIdQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(_ headers: SvixContracts1.App.Endpoint.Request.CreateHeaders, _ request: SvixContracts1.App.Endpoint.Request.Create) async throws(Svix.Failure) -> Svix.EndpointOut {
        try await self.contract.app.endpoint.create(appId: self.appId, headers, request)
    }
}
