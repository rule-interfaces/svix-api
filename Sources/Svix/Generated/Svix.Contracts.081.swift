public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stream {
    public struct EventType: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stream {
    public var eventType: Svix.Path.Stream.EventType { .init(contract: contract) }
}

extension Svix.Path.Stream.EventType {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.Stream.EventType.Request.GetQuery.Order? = nil,
        includeArchived: Bool? = nil,
        archiveStatus: SvixContracts2.Stream.EventType.Request.GetQuery.ArchiveStatus? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseStreamEventTypeOut {
        try await self.contract.stream.eventType.get(
            SvixContracts2.Stream.EventType.Request.GetQuery(limit: limit, iterator: iterator, order: order, includeArchived: includeArchived, archiveStatus: archiveStatus)
        )
    }

    public func create(
        _ headers: SvixContracts2.Stream.EventType.Request.CreateHeaders,
        _ request: SvixContracts2.Stream.EventType.Request.Create
    ) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
        try await self.contract.stream.eventType.create(headers, request)
    }
}
