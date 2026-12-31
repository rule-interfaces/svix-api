public import Svix_Contracts_1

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
        application: Svix.ApplicationIn? = nil,
        readOnly: Bool? = nil,
        capabilities: [SvixContracts1.Auth.AppPortalAccess.Request.Update.Capabilities]? = nil,
        featureFlags: [String]? = nil,
        expiry: UInt64? = nil,
        sessionId: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut {
        try await self.contract.auth.appPortalAccess.update(
            appId: self.appId,
            SvixContracts1.Auth.AppPortalAccess.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.AppPortalAccess.Request.Update(
                application: application,
                readOnly: readOnly,
                capabilities: capabilities,
                featureFlags: featureFlags,
                expiry: expiry,
                sessionId: sessionId
            )
        )
    }
}
