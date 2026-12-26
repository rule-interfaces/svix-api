public import Coder
public import IETF_RFC_3986
public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Oauth: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var oauth: Svix.Path.AppStep.EndpointStep.Oauth { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Oauth {
    public func get() async throws(Svix.Failure) -> Svix.EndpointOauthOut { try await self.contract.app.endpoint.oauth.get(appId: self.appId, endpointId: self.endpointId) }

    public func replace(
        grantType: SvixContracts1.App.Endpoint.Oauth.Request.Replace.GrantType,
        authMethod: SvixContracts1.App.Endpoint.Oauth.Request.Replace.AuthMethod,
        clientId: String,
        tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        jwtParams: Svix.ClientSecretJwtParamsIn? = nil,
        clientSecret: String? = nil,
        scopes: [String]? = nil,
        extraParams: [String: String]? = nil,
        refreshToken: String? = nil,
        extraHeaders: [String: String]? = nil
    ) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.oauth.replace(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Oauth.Request.Replace(
                grantType: grantType,
                authMethod: authMethod,
                clientId: clientId,
                tokenUrl: tokenUrl,
                jwtParams: jwtParams,
                clientSecret: clientSecret,
                scopes: scopes,
                extraParams: extraParams,
                refreshToken: refreshToken,
                extraHeaders: extraHeaders
            )
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.endpoint.oauth.delete(appId: self.appId, endpointId: self.endpointId) }
}
