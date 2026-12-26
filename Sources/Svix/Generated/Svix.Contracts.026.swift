public import Svix_Contracts_1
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
    public func update(
        _ headers: SvixContracts1.Auth.StreamPortalAccess.Request.UpdateHeaders,
        _ request: SvixContracts1.Auth.StreamPortalAccess.Request.Update
    ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut {
        try await self.contract.auth.streamPortalAccess.update(streamId: self.streamId, headers, request)
    }
}
