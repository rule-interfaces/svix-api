import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth {
    public struct Whoami: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var whoami: Svix.Path.Auth.Whoami { .init(contract: contract) }
}

extension Svix.Path.Auth.Whoami {
    public func get() async throws(Svix.Failure) -> Svix.WhoamiOut { try await self.contract.auth.whoami.get() }
}
