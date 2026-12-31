import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Environment {
    public struct Settings: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Environment {
    public var settings: Svix.Path.Environment.Settings { .init(contract: contract) }
}

extension Svix.Path.Environment.Settings {
    public func get() async throws(Svix.Failure) -> Svix.EnvironmentSettingsOut { try await self.contract.environment.settings.get() }
}
