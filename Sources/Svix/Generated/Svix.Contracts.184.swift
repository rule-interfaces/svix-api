public import Coder
public import IETF_RFC_3986
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.AutoconfigStep {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let autoconfigId: String
    }
}

extension Svix.Path.AppStep.AutoconfigStep {
    public var endpoint: Svix.Path.AppStep.AutoconfigStep.Endpoint { .init(contract: contract, appId: appId, autoconfigId: autoconfigId) }
}

extension Svix.Path.AppStep.AutoconfigStep.Endpoint {
    public func replace(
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
        headers: [String: String]? = nil
    ) async throws(Svix.Failure) -> Svix.EndpointOut {
        try await self.contract.app.autoconfig.endpoint.replace(
            appId: self.appId,
            autoconfigId: self.autoconfigId,
            SvixContracts1.App.Autoconfig.Endpoint.Request.Replace(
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
