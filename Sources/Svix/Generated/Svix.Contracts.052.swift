import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management {
    public struct CustomDomainStep: Sendable {
        package let contract: SvixContracts.API
        package let customDomainId: String
    }
}

extension Svix.Path.Management {
    public func customDomain(_ customDomainId: String) -> Svix.Path.Management.CustomDomainStep { .init(contract: contract, customDomainId: customDomainId) }
}

extension Svix.Path.Management.CustomDomainStep {
    public func get() async throws(Svix.Failure) -> Svix.CustomDomainOut { try await self.contract.management.customDomain.get(customDomainId: self.customDomainId) }

    public func delete() async throws(Svix.Failure) { try await self.contract.management.customDomain.delete(customDomainId: self.customDomainId) }

    public func disable(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.CustomDomainOut {
        try await self.contract.management.customDomain.disable(customDomainId: self.customDomainId, SvixContracts1.Management.CustomDomain.Request.DisableHeaders(idempotencyKey: idempotencyKey))
    }

    public func enable(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.CustomDomainOut {
        try await self.contract.management.customDomain.enable(customDomainId: self.customDomainId, SvixContracts1.Management.CustomDomain.Request.EnableHeaders(idempotencyKey: idempotencyKey))
    }
}
