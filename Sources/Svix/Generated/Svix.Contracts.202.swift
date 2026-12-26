public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep {
    public struct Sink: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.StreamStep {
    public var sink: Svix.Path.StreamStep.Sink { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.StreamStep.Sink {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.Stream.Sink.Request.GetStreamIdQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseStreamSinkOut {
        try await self.contract.stream.sink.get(streamId: self.streamId, SvixContracts2.Stream.Sink.Request.GetStreamIdQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(_ headers: SvixContracts2.Stream.Sink.Request.CreateHeaders, _ request: SvixContracts2.Stream.Sink.Request.Create) async throws(Svix.Failure) -> Svix.StreamSinkOut {
        try await self.contract.stream.sink.create(streamId: self.streamId, headers, request)
    }
}
