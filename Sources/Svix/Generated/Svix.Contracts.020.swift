import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Dashboard.McpOauth {
    public struct Consent: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.Dashboard.McpOauth {
    public var consent: Svix.Path.Auth.Dashboard.McpOauth.Consent { .init(contract: contract) }
}

extension Svix.Path.Auth.Dashboard.McpOauth.Consent {
    public func create(
        clientId: String,
        redirectUri: String,
        codeChallenge: String,
        codeChallengeMethod: String,
        state: String? = nil,
        resource: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.McpOAuthConsentOut {
        try await self.contract.auth.dashboard.mcpOauth.consent.create(
            SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.Create(
                clientId: clientId,
                redirectUri: redirectUri,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                state: state,
                resource: resource
            )
        )
    }
}
