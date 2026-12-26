public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Attempt.EndpointStep {
    public struct Count: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.Attempt.EndpointStep {
    public var count: Svix.Path.AppStep.Attempt.EndpointStep.Count { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.Attempt.EndpointStep.Count {
    public func get(
        status: Int64? = nil,
        statusCodeClass: Int64? = nil,
        channel: String? = nil,
        tag: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.CountOut {
        try await self.contract.app.attempt.endpoint.count.get(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Attempt.Endpoint.Count.Request.GetQuery(
                status: status,
                statusCodeClass: statusCodeClass,
                channel: channel,
                tag: tag,
                before: before,
                after: after,
                eventTypes: eventTypes
            )
        )
    }
}
