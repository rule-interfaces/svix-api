import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct Headers: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var headers: Svix.Path.StreamStep.Sink.Item.Headers { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.Headers {
    public func get() async throws(Svix.Failure) -> Svix.EndpointHeadersOut { try await self.contract.stream.sink.headers.get(streamId: self.streamId, sinkId: self.sinkId) }

    public func update(headers: [String: String?]) async throws(Svix.Failure) -> Svix.EndpointHeadersOut {
        try await self.contract.stream.sink.headers.update(streamId: self.streamId, sinkId: self.sinkId, SvixContracts2.Stream.Sink.Headers.Request.Update(headers: headers))
    }
}
