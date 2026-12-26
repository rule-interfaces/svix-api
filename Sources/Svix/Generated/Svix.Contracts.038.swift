public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth {
    public struct Key: Sendable {
        package let contract: SvixContracts.API
        package let keyId: String
    }
}

extension Svix.Path.Auth {
    public func key(_ keyId: String) -> Svix.Path.Auth.Key { .init(contract: contract, keyId: keyId) }
}

extension Svix.Path.Auth.Key {
    public func replace(name: String) async throws(Svix.Failure) -> Svix.GlobalApiTokenCensoredOut {
        try await self.contract.auth.orgGroupAdminToken.replace(keyId: self.keyId, SvixContracts1.Auth.OrgGroupAdminToken.Request.Replace(name: name))
    }

    public func expire(_ headers: SvixContracts1.Auth.OrgGroupAdminToken.Request.ExpireHeaders, _ request: SvixContracts1.Auth.OrgGroupAdminToken.Request.Expire) async throws(Svix.Failure) {
        try await self.contract.auth.orgGroupAdminToken.expire(keyId: self.keyId, headers, request)
    }
}
