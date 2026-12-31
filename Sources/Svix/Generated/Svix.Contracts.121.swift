public import Coder
public import IETF_RFC_3986
public import Svix_Contracts_1

extension Svix.Path.AppStep {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var endpoint: Svix.Path.AppStep.Endpoint { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Endpoint {
    public func get(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.App.Endpoint.Request.GetAppIdQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseEndpointOut {
        try await self.contract.app.endpoint.get(appId: self.appId, SvixContracts1.App.Endpoint.Request.GetAppIdQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        channelsQuery: String? = nil,
        secret: String? = nil,
        metadata: [String: String]? = nil,
        headers: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.EndpointOut {
        try await self.contract.app.endpoint.create(
            appId: self.appId,
            SvixContracts1.App.Endpoint.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Request.Create(
                url: url,
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                disabled: disabled,
                eventTypes: eventTypes,
                channels: channels,
                channelsQuery: channelsQuery,
                secret: secret,
                metadata: metadata,
                headers: headers
            )
        )
    }
}
