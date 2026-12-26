public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts2.Stats.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventTypes: EventTypes.Interface, Sendable {
        public protocol Interface {
            func replace() async throws(Svix.Failure) -> Svix.AggregateEventTypesOut
        }
    }
}

extension SvixContracts2.Stats.Usage.EventTypes: HTTP.Interface {}

extension SvixContracts2.Stats.Usage.EventTypes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stats/usage/event-types"
    }
}
