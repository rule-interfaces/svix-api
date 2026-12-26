public import Svix_Contracts_1
public import Svix_Types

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

    public func create(_ headers: SvixContracts1.App.Destination.Request.CreateHeaders, _ request: SvixContracts1.App.Destination.Request.Create) async throws(Svix.Failure) -> Svix.DestinationOut {
        try await self.contract.app.destination.create(appId: self.appId, headers, request)
    }
}
