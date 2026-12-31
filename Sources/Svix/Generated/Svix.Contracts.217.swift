import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Events {
    public struct Latest: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.StreamStep.Events {
    public var latest: Svix.Path.StreamStep.Events.Latest { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.StreamStep.Events.Latest {
    public func get(limit: UInt64? = nil) async throws(Svix.Failure) -> Svix.LatestEventsOut {
        try await self.contract.stream.events.latest.get(streamId: self.streamId, SvixContracts2.Stream.Events.Latest.Request.GetQuery(limit: limit))
    }
}
