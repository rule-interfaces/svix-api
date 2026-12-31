import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Connector.Oauth {
    public struct Slack: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Connector.Oauth {
    public var slack: Svix.Path.Connector.Oauth.Slack { .init(contract: contract) }
}

extension Svix.Path.Connector.Oauth.Slack {
    public func create(code: String, redirectUri: String, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.IncomingWebhookPayloadOut {
        try await self.contract.connector.oauth.slack.create(
            SvixContracts2.Connector.Oauth.Slack.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Connector.Oauth.Slack.Request.Create(code: code, redirectUri: redirectUri)
        )
    }
}
