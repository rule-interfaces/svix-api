public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.EventType.List {
    public struct All: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType.List {
    public var all: Svix.Path.EventType.List.All { .init(contract: contract) }
}

extension Svix.Path.EventType.List.All {
    public func get(iterator: String? = nil, archiveStatus: SvixContracts2.EventType.List.All.Request.GetQuery.ArchiveStatus? = nil) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut {
        try await self.contract.eventType.list.all.get(SvixContracts2.EventType.List.All.Request.GetQuery(iterator: iterator, archiveStatus: archiveStatus))
    }
}
