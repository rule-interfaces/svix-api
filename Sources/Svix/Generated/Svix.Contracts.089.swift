public import Coder
public import IETF_RFC_3986
public import Svix_Contracts_2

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
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [String]? = nil,
        secret: String? = nil,
        metadata: [String: String]? = nil,
        headers: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut {
        try await self.contract.operationalWebhook.endpoint.create(
            SvixContracts2.OperationalWebhook.Endpoint.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.OperationalWebhook.Endpoint.Request.Create(
                url: url,
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                disabled: disabled,
                eventTypes: eventTypes,
                secret: secret,
                metadata: metadata,
                headers: headers
            )
        )
    }
}
