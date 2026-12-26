public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.AppPortalAccess {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Auth.AppPortalAccess {
    public func callAsFunction(_ appId: String) -> Svix.Path.Auth.AppPortalAccess.Item { .init(contract: contract, appId: appId) }
}

extension Svix.Path.Auth.AppPortalAccess.Item {
    public func update(
        _ headers: SvixContracts1.Auth.AppPortalAccess.Request.UpdateHeaders,
        _ request: SvixContracts1.Auth.AppPortalAccess.Request.Update
    ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut {
        try await self.contract.auth.appPortalAccess.update(appId: self.appId, headers, request)
    }
}
