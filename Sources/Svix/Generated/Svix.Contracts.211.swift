public import Coder
public import IETF_RFC_3339
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct Attempt: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var attempt: Svix.Path.StreamStep.Sink.Item.Attempt { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.Attempt {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        status: Int64? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseSinkAttemptOut {
        try await self.contract.stream.sink.attempt.get(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts2.Stream.Sink.Attempt.Request.GetStreamIdSinkIdQuery(limit: limit, iterator: iterator, status: status, before: before, after: after, withContent: withContent)
        )
    }
}
