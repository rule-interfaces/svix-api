public import Svix_Contracts_1

extension Svix.Path.AppStep {
    public struct Autoconfig: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var autoconfig: Svix.Path.AppStep.Autoconfig { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Autoconfig {
    public func get(
        status: SvixContracts1.App.Autoconfig.Request.GetAppIdQuery.Status? = nil,
        endpId: String? = nil,
        destId: String? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseAutoConfigSubscriptionOut {
        try await self.contract.app.autoconfig.get(appId: self.appId, SvixContracts1.App.Autoconfig.Request.GetAppIdQuery(status: status, endpId: endpId, destId: destId))
    }

    public func create(featureFlags: [String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.AutoConfigOut {
        try await self.contract.app.autoconfig.create(
            appId: self.appId,
            SvixContracts1.App.Autoconfig.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Autoconfig.Request.Create(featureFlags: featureFlags)
        )
    }
}
