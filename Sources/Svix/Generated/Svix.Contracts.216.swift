public import JSON
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep {
    public struct Events: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.StreamStep {
    public var events: Svix.Path.StreamStep.Events { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.StreamStep.Events {
    public func callAsFunction(events: [Svix.EventIn], stream: Svix.StreamIn? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.stream.events(
            streamId: self.streamId,
            SvixContracts2.Stream.Events.RequestValues.CallAsFunctionHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Events.RequestValues.CallAsFunction(events: events, stream: stream)
        )
    }
}
