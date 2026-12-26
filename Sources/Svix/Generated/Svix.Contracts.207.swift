public import JSON
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct Transformation: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var transformation: Svix.Path.StreamStep.Sink.Item.Transformation { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.Transformation {
    public func get() async throws(Svix.Failure) -> Svix.SinkTransformationOut { try await self.contract.stream.sink.transformation.get(streamId: self.streamId, sinkId: self.sinkId) }

    public func update(code: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.stream.sink.transformation.update(streamId: self.streamId, sinkId: self.sinkId, SvixContracts2.Stream.Sink.Transformation.Request.Update(code: code))
    }
}
