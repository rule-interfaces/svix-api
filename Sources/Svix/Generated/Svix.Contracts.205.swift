import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct LastAckedEvent: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var lastAckedEvent: Svix.Path.StreamStep.Sink.Item.LastAckedEvent { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.LastAckedEvent {
    public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.stream.sink.lastAckedEvent.get(streamId: self.streamId, sinkId: self.sinkId) }
}
