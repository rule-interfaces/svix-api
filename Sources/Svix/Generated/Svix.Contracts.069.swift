import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stats.Usage {
    public struct EventTypes: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stats.Usage {
    public var eventTypes: Svix.Path.Stats.Usage.EventTypes { .init(contract: contract) }
}

extension Svix.Path.Stats.Usage.EventTypes {
    public func replace() async throws(Svix.Failure) -> Svix.AggregateEventTypesOut { try await self.contract.stats.usage.eventTypes.replace() }
}
