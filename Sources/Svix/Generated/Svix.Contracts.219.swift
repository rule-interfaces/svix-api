import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep {
    public struct AlertEmail: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.StreamStep {
    public var alertEmail: Svix.Path.StreamStep.AlertEmail { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.StreamStep.AlertEmail {
    public func update(email: String? = nil) async throws(Svix.Failure) {
        try await self.contract.stream.alertEmail.update(streamId: self.streamId, SvixContracts2.Stream.AlertEmail.Request.Update(email: email))
    }
}
