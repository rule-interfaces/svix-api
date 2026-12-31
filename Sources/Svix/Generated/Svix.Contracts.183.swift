import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct Integ: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let integId: String
    }
}

extension Svix.Path.AppStep {
    public func integ(_ integId: String) -> Svix.Path.AppStep.Integ { .init(contract: contract, appId: appId, integId: integId) }
}

extension Svix.Path.AppStep.Integ {
    public func get() async throws(Svix.Failure) -> Svix.IntegrationOut { try await self.contract.app.integration.get(appId: self.appId, integId: self.integId) }

    public func replace(name: String, featureFlags: [String]? = nil) async throws(Svix.Failure) -> Svix.IntegrationOut {
        try await self.contract.app.integration.replace(appId: self.appId, integId: self.integId, SvixContracts1.App.Integration.Request.Replace(name: name, featureFlags: featureFlags))
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.integration.delete(appId: self.appId, integId: self.integId) }
}
