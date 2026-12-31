public import Svix_Contracts_2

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

    public func create(
        type: SvixContracts2.Stream.Sink.Request.Create.TypeValue,
        uid: String? = nil,
        status: SvixContracts2.Stream.Sink.Request.Create.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts2.Stream.Sink.Request.Create.Config? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.StreamSinkOut {
        try await self.contract.stream.sink.create(
            streamId: self.streamId,
            SvixContracts2.Stream.Sink.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Sink.Request.Create(
                type: type,
                uid: uid,
                status: status,
                batchSize: batchSize,
                maxWaitSecs: maxWaitSecs,
                eventTypes: eventTypes,
                channels: channels,
                metadata: metadata,
                config: config
            )
        )
    }
}
