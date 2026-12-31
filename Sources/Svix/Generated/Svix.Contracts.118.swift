import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct SettingsInternal: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var settingsInternal: Svix.Path.AppStep.SettingsInternal { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.SettingsInternal {
    public func get() async throws(Svix.Failure) -> Svix.ApplicationSettingsOut { try await self.contract.app.settingsInternal.get(appId: self.appId) }

    public func update(nonRetryableStatusCodes: [Int64]? = nil) async throws(Svix.Failure) -> Svix.ApplicationSettingsOut {
        try await self.contract.app.settingsInternal.update(appId: self.appId, SvixContracts1.App.SettingsInternal.Request.Update(nonRetryableStatusCodes: nonRetryableStatusCodes))
    }
}
