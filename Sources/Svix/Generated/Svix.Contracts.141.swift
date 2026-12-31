public import Svix_Contracts_1

extension Svix.Path.AppStep {
    public struct Integration: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var integration: Svix.Path.AppStep.Integration { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Integration {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.App.Integration.Request.GetAppIdQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseIntegrationOut {
        try await self.contract.app.integration.get(appId: self.appId, SvixContracts1.App.Integration.Request.GetAppIdQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(name: String, featureFlags: [String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.IntegrationOut {
        try await self.contract.app.integration.create(
            appId: self.appId,
            SvixContracts1.App.Integration.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Integration.Request.Create(name: name, featureFlags: featureFlags)
        )
    }
}
