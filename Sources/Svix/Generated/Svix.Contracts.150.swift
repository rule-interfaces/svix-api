import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Inbound {
    public struct RotateUrl: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Inbound {
    public var rotateUrl: Svix.Path.AppStep.Inbound.RotateUrl { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Inbound.RotateUrl {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.RotatedUrlOut {
        try await self.contract.app.inbound.rotateUrl.create(appId: self.appId, SvixContracts1.App.Inbound.RotateUrl.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
