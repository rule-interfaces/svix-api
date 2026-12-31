import Svix_Contracts_1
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
    public func expire(expiry: Int32? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.management.authentication.apiKey.expire(
            envId: self.envId,
            keyId: self.keyId,
            SvixContracts1.Management.Authentication.ApiKey.Request.ExpireHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Management.Authentication.ApiKey.Request.Expire(expiry: expiry)
        )
    }

    public func get() async throws(Svix.Failure) -> Svix.ApiKeyCensoredOut { try await self.contract.management.authentication.apiKey.get(envId: self.envId, keyId: self.keyId) }

    public func replace(name: String) async throws(Svix.Failure) -> Svix.ApiKeyCensoredOut {
        try await self.contract.management.authentication.apiKey.replace(envId: self.envId, keyId: self.keyId, SvixContracts1.Management.Authentication.ApiKey.Request.Replace(name: name))
    }

    public func update(name: String? = nil, scopes: [String]? = nil) async throws(Svix.Failure) -> Svix.ApiKeyCensoredOut {
        try await self.contract.management.authentication.apiKey.update(
            envId: self.envId,
            keyId: self.keyId,
            SvixContracts1.Management.Authentication.ApiKey.Request.Update(name: name, scopes: scopes)
        )
    }
}
