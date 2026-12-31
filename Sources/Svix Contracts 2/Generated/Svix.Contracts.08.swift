import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.EventType {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetrySchedule: RetrySchedule.Interface, Sendable {
        public protocol Interface {
            func get(eventTypeName: String) async throws(Svix.Failure) -> Svix.RetryScheduleInOut
            func replace(eventTypeName: String, _ request: SvixContracts2.EventType.RetrySchedule.Request.Replace) async throws(Svix.Failure) -> Svix.RetryScheduleInOut
        }
    }
}

extension SvixContracts2.EventType.RetrySchedule: HTTP.Interface {}

extension SvixContracts2.EventType.RetrySchedule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type"
        \.eventTypeName
        "retry-schedule"
    }
}

extension SvixContracts2.EventType.RetrySchedule.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/event-type"
        \.eventTypeName
        "retry-schedule"
        HTTP.Body.json(SvixContracts2.EventType.RetrySchedule.Request.Replace.self)
    }
}

extension SvixContracts2.EventType.RetrySchedule {
    public enum Request {}
}

extension SvixContracts2.EventType.RetrySchedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("retrySchedule")
        public var retrySchedule: [Svix.Duration]?

        public init(retrySchedule: [Svix.Duration]? = nil) {
            self.retrySchedule = retrySchedule
        }
    }
}
