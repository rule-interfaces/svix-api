import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management.EnvironmentSettings {
    public struct CustomerOtel: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management.EnvironmentSettings {
    public var customerOtel: Svix.Path.Management.EnvironmentSettings.CustomerOtel { .init(contract: contract) }
}

extension Svix.Path.Management.EnvironmentSettings.CustomerOtel {
    public func get() async throws(Svix.Failure) -> Svix.OtelConfigOut { try await self.contract.management.environmentSettings.customerOtel.get() }

    public func replace(url: String, additionalHeaders: [String: String]? = nil) async throws(Svix.Failure) {
        try await self.contract.management.environmentSettings.customerOtel.replace(
            SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Request.Replace(url: url, additionalHeaders: additionalHeaders)
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.management.environmentSettings.customerOtel.delete() }
}
