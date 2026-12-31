public import Svix_Contracts_2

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
        name: String,
        description: String? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        deprecated: Bool? = nil,
        archived: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
        try await self.contract.stream.eventType.create(
            SvixContracts2.Stream.EventType.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.EventType.Request.Create(
                name: name,
                description: description,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                deprecated: deprecated,
                archived: archived
            )
        )
    }
}
