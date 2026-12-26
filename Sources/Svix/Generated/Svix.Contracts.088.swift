public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.OperationalWebhook {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.OperationalWebhook {
    public var endpoint: Svix.Path.OperationalWebhook.Endpoint { .init(contract: contract) }
}

extension Svix.Path.OperationalWebhook.Endpoint {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseOperationalWebhookEndpointOut {
        try await self.contract.operationalWebhook.endpoint.get(SvixContracts2.OperationalWebhook.Endpoint.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        _ headers: SvixContracts2.OperationalWebhook.Endpoint.Request.CreateHeaders,
        _ request: SvixContracts2.OperationalWebhook.Endpoint.Request.Create
    ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut {
        try await self.contract.operationalWebhook.endpoint.create(headers, request)
    }
}
