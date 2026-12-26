public import Svix_Contracts_2
public import Svix_Types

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

    public func create(_ headers: SvixContracts2.Stream.Request.CreateHeaders, _ request: SvixContracts2.Stream.Request.Create) async throws(Svix.Failure) -> Svix.StreamOut {
        try await self.contract.stream.create(headers, request)
    }
}
