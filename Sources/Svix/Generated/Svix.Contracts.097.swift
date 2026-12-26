public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Connector.Oauth {
    public struct Discord: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Connector.Oauth {
    public var discord: Svix.Path.Connector.Oauth.Discord { .init(contract: contract) }
}

extension Svix.Path.Connector.Oauth.Discord {
    public func create(
        _ headers: SvixContracts2.Connector.Oauth.Discord.Request.CreateHeaders,
        _ request: SvixContracts2.Connector.Oauth.Discord.Request.Create
    ) async throws(Svix.Failure) -> Svix.IncomingWebhookPayloadOut {
        try await self.contract.connector.oauth.discord.create(headers, request)
    }
}
