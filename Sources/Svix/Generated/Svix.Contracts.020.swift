public import Svix_Contracts_1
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
        _ headers: SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.Dashboard.McpOauth.Consent.Request.Create
    ) async throws(Svix.Failure) -> Svix.McpOAuthConsentOut {
        try await self.contract.auth.dashboard.mcpOauth.consent.create(headers, request)
    }
}
