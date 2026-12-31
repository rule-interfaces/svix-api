public import Svix_Contracts_2

extension Svix.Path {
    public struct Stream: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var stream: Svix.Path.Stream { .init(contract: contract) }
}

extension Svix.Path.Stream {
    public func get(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Stream.Request.GetQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseStreamOut {
        try await self.contract.stream.get(SvixContracts2.Stream.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(name: String, uid: String? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.StreamOut {
        try await self.contract.stream.create(
            SvixContracts2.Stream.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Request.Create(name: name, uid: uid, metadata: metadata)
        )
    }
}
