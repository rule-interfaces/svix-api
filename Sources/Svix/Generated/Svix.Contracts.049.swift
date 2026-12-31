import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management.EnvironmentSettings.CustomerOtel {
    public struct Test: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management.EnvironmentSettings.CustomerOtel {
    public var test: Svix.Path.Management.EnvironmentSettings.CustomerOtel.Test { .init(contract: contract) }
}

extension Svix.Path.Management.EnvironmentSettings.CustomerOtel.Test {
    public func create(otelConfig: Svix.OtelConfigIn? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.management.environmentSettings.customerOtel.test.create(
            SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Test.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Test.Request.Create(otelConfig: otelConfig)
        )
    }
}
