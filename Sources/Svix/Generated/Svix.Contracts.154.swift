import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep.Connector.Oauth {
    public struct Hubspot: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.Connector.Oauth {
    public var hubspot: Svix.Path.AppStep.EndpointStep.Connector.Oauth.Hubspot { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Connector.Oauth.Hubspot {
    public func replace(refreshToken: String) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.connector.oauth.hubspot.replace(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Request.Replace(refreshToken: refreshToken)
        )
    }
}
