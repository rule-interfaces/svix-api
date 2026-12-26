public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct EventType: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var eventType: Svix.Path.EventType { .init(contract: contract) }
}

extension Svix.Path.EventType {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.EventType.Request.GetQuery.Order? = nil,
        includeArchived: Bool? = nil,
        archiveStatus: SvixContracts2.EventType.Request.GetQuery.ArchiveStatus? = nil,
        withContent: Bool? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut {
        try await self.contract.eventType.get(
            SvixContracts2.EventType.Request.GetQuery(limit: limit, iterator: iterator, order: order, includeArchived: includeArchived, archiveStatus: archiveStatus, withContent: withContent)
        )
    }

    public func create(_ headers: SvixContracts2.EventType.Request.CreateHeaders, _ request: SvixContracts2.EventType.Request.Create) async throws(Svix.Failure) -> Svix.EventTypeOut {
        try await self.contract.eventType.create(headers, request)
    }
}
