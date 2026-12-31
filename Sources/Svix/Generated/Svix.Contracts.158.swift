import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct SettingsInternal: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var settingsInternal: Svix.Path.AppStep.EndpointStep.SettingsInternal { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.SettingsInternal {
    public func get() async throws(Svix.Failure) -> Svix.EndpointSettings { try await self.contract.app.endpoint.settingsInternal.get(appId: self.appId, endpointId: self.endpointId) }

    public func update(responseTimeout: Int64? = nil, disableEndpointOnFailureCount: UInt32? = nil, skipAutoDisableOnFailure: Bool? = nil) async throws(Svix.Failure) -> Svix.EndpointSettings {
        try await self.contract.app.endpoint.settingsInternal.update(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.SettingsInternal.Request.Update(
                responseTimeout: responseTimeout,
                disableEndpointOnFailureCount: disableEndpointOnFailureCount,
                skipAutoDisableOnFailure: skipAutoDisableOnFailure
            )
        )
    }
}
