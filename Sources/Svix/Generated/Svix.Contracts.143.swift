public import Svix_Contracts_1

extension Svix.Path.AppStep {
    public struct Destination: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var destination: Svix.Path.AppStep.Destination { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Destination {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.App.Destination.Request.GetAppIdQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseDestinationOut {
        try await self.contract.app.destination.get(appId: self.appId, SvixContracts1.App.Destination.Request.GetAppIdQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        type: SvixContracts1.App.Destination.Request.Create.TypeValue,
        uid: String? = nil,
        status: SvixContracts1.App.Destination.Request.Create.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts1.App.Destination.Request.Create.Config? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.DestinationOut {
        try await self.contract.app.destination.create(
            appId: self.appId,
            SvixContracts1.App.Destination.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Destination.Request.Create(
                type: type,
                uid: uid,
                status: status,
                batchSize: batchSize,
                maxWaitSecs: maxWaitSecs,
                eventTypes: eventTypes,
                channels: channels,
                metadata: metadata,
                config: config
            )
        )
    }
}
