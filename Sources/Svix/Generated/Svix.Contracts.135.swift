public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Attempt {
    public struct EndpointStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.Attempt {
    public func endpoint(_ endpointId: String) -> Svix.Path.AppStep.Attempt.EndpointStep { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.Attempt.EndpointStep {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        status: Int64? = nil,
        statusCodeClass: Int64? = nil,
        channel: String? = nil,
        tag: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil,
        withMsg: Bool? = nil,
        expandedStatuses: Bool? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseMessageAttemptOut {
        try await self.contract.app.attempt.endpoint.get(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Attempt.Endpoint.Request.GetQuery(
                limit: limit,
                iterator: iterator,
                status: status,
                statusCodeClass: statusCodeClass,
                channel: channel,
                tag: tag,
                before: before,
                after: after,
                withContent: withContent,
                withMsg: withMsg,
                expandedStatuses: expandedStatuses,
                eventTypes: eventTypes
            )
        )
    }
}
