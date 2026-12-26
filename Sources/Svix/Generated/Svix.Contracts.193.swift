public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct Attempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public var attempt: Svix.Path.AppStep.DestinationStep.Attempt { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.Attempt {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        status: Int64? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseDestinationAttemptOut {
        try await self.contract.app.destination.attempt.get(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Attempt.Request.GetAppIdDestinationIdQuery(limit: limit, iterator: iterator, status: status, before: before, after: after, withContent: withContent)
        )
    }
}
