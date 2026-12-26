import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct AlertEmail: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var alertEmail: Svix.Path.AppStep.AlertEmail { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.AlertEmail {
    public func update(email: String? = nil) async throws(Svix.Failure) {
        try await self.contract.app.alertEmail.update(appId: self.appId, SvixContracts1.App.AlertEmail.Request.Update(email: email))
    }
}
