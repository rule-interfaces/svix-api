import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct AttemptStep: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
        package let attemptId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public func attempt(_ attemptId: String) -> Svix.Path.StreamStep.Sink.Item.AttemptStep { .init(contract: contract, streamId: streamId, sinkId: sinkId, attemptId: attemptId) }
}

extension Svix.Path.StreamStep.Sink.Item.AttemptStep {
    public func get() async throws(Svix.Failure) -> Svix.SinkAttemptOut { try await self.contract.stream.sink.attempt.get(streamId: self.streamId, sinkId: self.sinkId, attemptId: self.attemptId) }
}
