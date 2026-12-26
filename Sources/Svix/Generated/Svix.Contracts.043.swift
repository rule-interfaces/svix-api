public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management.Authentication.Item {
    public struct Key: Sendable {
        package let contract: SvixContracts.API
        package let envId: String
        package let keyId: String
    }
}

extension Svix.Path.Management.Authentication.Item {
    public func key(_ keyId: String) -> Svix.Path.Management.Authentication.Item.Key { .init(contract: contract, envId: envId, keyId: keyId) }
}

extension Svix.Path.Management.Authentication.Item.Key {
    public func expire(
        _ headers: SvixContracts1.Management.Authentication.ApiToken.Request.ExpireHeaders,
        _ request: SvixContracts1.Management.Authentication.ApiToken.Request.Expire
    ) async throws(Svix.Failure) {
        try await self.contract.management.authentication.apiToken.expire(envId: self.envId, keyId: self.keyId, headers, request)
    }

    public func get() async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut { try await self.contract.management.authentication.apiToken.get(envId: self.envId, keyId: self.keyId) }

    public func replace(name: String) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut {
        try await self.contract.management.authentication.apiToken.replace(envId: self.envId, keyId: self.keyId, SvixContracts1.Management.Authentication.ApiToken.Request.Replace(name: name))
    }

    public func update(name: String? = nil, scopes: [String]? = nil) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut {
        try await self.contract.management.authentication.apiToken.update(
            envId: self.envId,
            keyId: self.keyId,
            SvixContracts1.Management.Authentication.ApiToken.Request.Update(name: name, scopes: scopes)
        )
    }
}
