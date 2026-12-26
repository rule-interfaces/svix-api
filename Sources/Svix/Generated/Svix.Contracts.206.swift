import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct NextEvent: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var nextEvent: Svix.Path.StreamStep.Sink.Item.NextEvent { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.NextEvent {
    public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.stream.sink.nextEvent.get(streamId: self.streamId, sinkId: self.sinkId) }
}
