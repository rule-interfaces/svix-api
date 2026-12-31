public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Svix_Contracts_2

extension Svix.Path.StreamStep.Sink {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink {
    public func callAsFunction(_ sinkId: String) -> Svix.Path.StreamStep.Sink.Item { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item {
    public func get() async throws(Svix.Failure) -> Svix.StreamSinkOut { try await self.contract.stream.sink.get(streamId: self.streamId, sinkId: self.sinkId) }

    public func replace(
        type: SvixContracts2.Stream.Sink.Request.Replace.TypeValue,
        uid: String? = nil,
        status: SvixContracts2.Stream.Sink.Request.Replace.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts2.Stream.Sink.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> Svix.StreamSinkOut {
        try await self.contract.stream.sink.replace(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts2.Stream.Sink.Request.Replace(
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
        ).body
    }

    public func update(
        type: SvixContracts2.Stream.Sink.Request.Update.TypeValue,
        uid: String? = nil,
        status: SvixContracts2.Stream.Sink.Request.Update.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts2.Stream.Sink.Request.Update.Config? = nil
    ) async throws(Svix.Failure) -> Svix.StreamSinkOut {
        try await self.contract.stream.sink.update(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts2.Stream.Sink.Request.Update(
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

    public func delete() async throws(Svix.Failure) { try await self.contract.stream.sink.delete(streamId: self.streamId, sinkId: self.sinkId) }

    public func sendExample(events: [Svix.EventIn], idempotencyKey: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.stream.sink.sendExample(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts2.Stream.Sink.Request.SendExampleHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Sink.Request.SendExample(events: events)
        )
    }

    public func forceRetry(idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.stream.sink.forceRetry(streamId: self.streamId, sinkId: self.sinkId, SvixContracts2.Stream.Sink.Request.ForceRetryHeaders(idempotencyKey: idempotencyKey))
    }

    public func skip(
        _ query: SvixContracts2.Stream.Sink.Request.SkipQuery,
        _ headers: SvixContracts2.Stream.Sink.Request.SkipHeaders,
        _ request: SvixContracts2.Stream.Sink.Request.Skip
    ) async throws(Svix.Failure) {
        try await self.contract.stream.sink.skip(streamId: self.streamId, sinkId: self.sinkId, query, headers, request)
    }

    public func replaceReply(
        type: SvixContracts2.Stream.Sink.Request.Replace.TypeValue,
        uid: String? = nil,
        status: SvixContracts2.Stream.Sink.Request.Replace.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts2.Stream.Sink.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.StreamSinkOut> {
        try await self.contract.stream.sink.replace(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts2.Stream.Sink.Request.Replace(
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
