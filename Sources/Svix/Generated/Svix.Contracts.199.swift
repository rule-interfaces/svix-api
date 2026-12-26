import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.EventTypeStep {
    public struct RetrySchedule: Sendable {
        package let contract: SvixContracts.API
        package let eventTypeName: String
    }
}

extension Svix.Path.EventTypeStep {
    public var retrySchedule: Svix.Path.EventTypeStep.RetrySchedule { .init(contract: contract, eventTypeName: eventTypeName) }
}

extension Svix.Path.EventTypeStep.RetrySchedule {
    public func get() async throws(Svix.Failure) -> Svix.RetryScheduleInOut { try await self.contract.eventType.retrySchedule.get(eventTypeName: self.eventTypeName) }

    public func replace(retrySchedule: [Svix.Duration]? = nil) async throws(Svix.Failure) -> Svix.RetryScheduleInOut {
        try await self.contract.eventType.retrySchedule.replace(eventTypeName: self.eventTypeName, SvixContracts2.EventType.RetrySchedule.Request.Replace(retrySchedule: retrySchedule))
    }
}
