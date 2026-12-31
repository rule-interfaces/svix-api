import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Connector.Oauth {
    public struct Hubspot: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Connector.Oauth {
    public var hubspot: Svix.Path.Connector.Oauth.Hubspot { .init(contract: contract) }
}

extension Svix.Path.Connector.Oauth.Hubspot {
    public func create(code: String, redirectUri: String, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.OAuthPayloadOut {
        try await self.contract.connector.oauth.hubspot.create(
            SvixContracts2.Connector.Oauth.Hubspot.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Connector.Oauth.Hubspot.Request.Create(code: code, redirectUri: redirectUri)
        )
    }
}
