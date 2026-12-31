public import Coder
public import IETF_RFC_3339
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct Events: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var events: Svix.Path.StreamStep.Sink.Item.Events { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.Events {
    public func get(limit: UInt64? = nil, iterator: String? = nil, after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Svix.Failure) -> Svix.EventStreamOut {
        try await self.contract.stream.sink.events.get(streamId: self.streamId, sinkId: self.sinkId, SvixContracts2.Stream.Sink.Events.Request.GetQuery(limit: limit, iterator: iterator, after: after))
    }
}
