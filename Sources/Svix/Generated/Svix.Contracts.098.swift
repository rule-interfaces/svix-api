import Svix_Contracts_2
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
    public func create(code: String, redirectUri: String, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.IncomingWebhookPayloadOut {
        try await self.contract.connector.oauth.discord.create(
            SvixContracts2.Connector.Oauth.Discord.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Connector.Oauth.Discord.Request.Create(code: code, redirectUri: redirectUri)
        )
    }
}
