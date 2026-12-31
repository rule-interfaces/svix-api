import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.StreamPortalAccess {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.Auth.StreamPortalAccess {
    public func callAsFunction(_ streamId: String) -> Svix.Path.Auth.StreamPortalAccess.Item { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.Auth.StreamPortalAccess.Item {
    public func update(featureFlags: [String]? = nil, expiry: UInt64? = nil, sessionId: String? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.AppPortalAccessOut {
        try await self.contract.auth.streamPortalAccess.update(
            streamId: self.streamId,
            SvixContracts1.Auth.StreamPortalAccess.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.StreamPortalAccess.Request.Update(featureFlags: featureFlags, expiry: expiry, sessionId: sessionId)
        )
    }
}
