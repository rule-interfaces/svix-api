public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Stream {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.Auth.Stream {
    public func callAsFunction(_ streamId: String) -> Svix.Path.Auth.Stream.Item { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.Auth.Stream.Item {
    public func expireAll(_ headers: SvixContracts1.Auth.Stream.Request.ExpireAllHeaders, _ request: SvixContracts1.Auth.Stream.Request.ExpireAll) async throws(Svix.Failure) {
        try await self.contract.auth.stream.expireAll(streamId: self.streamId, headers, request)
    }
}
