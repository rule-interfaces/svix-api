public import Coder
public import IETF_RFC_3986
public import Svix_Contracts_2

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

    public func create(
        name: String,
        transformation: String,
        uid: String? = nil,
        logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        description: String? = nil,
        kind: SvixContracts2.Connector.Request.Create.Kind? = nil,
        instructions: String? = nil,
        allowedEventTypes: [String]? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        productType: SvixContracts2.Connector.Request.Create.ProductType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.ConnectorOut {
        try await self.contract.connector.create(
            SvixContracts2.Connector.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Connector.Request.Create(
                name: name,
                transformation: transformation,
                uid: uid,
                logo: logo,
                description: description,
                kind: kind,
                instructions: instructions,
                allowedEventTypes: allowedEventTypes,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                productType: productType
            )
        )
    }
}
