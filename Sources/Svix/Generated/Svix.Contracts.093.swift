public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct Connector: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var connector: Svix.Path.Connector { .init(contract: contract) }
}

extension Svix.Path.Connector {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.Connector.Request.GetQuery.Order? = nil,
        productType: SvixContracts2.Connector.Request.GetQuery.ProductType? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseConnectorOut {
        try await self.contract.connector.get(SvixContracts2.Connector.Request.GetQuery(limit: limit, iterator: iterator, order: order, productType: productType))
    }

    public func create(_ headers: SvixContracts2.Connector.Request.CreateHeaders, _ request: SvixContracts2.Connector.Request.Create) async throws(Svix.Failure) -> Svix.ConnectorOut {
        try await self.contract.connector.create(headers, request)
    }
}
