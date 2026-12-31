public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts2.Stream.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, _ query: SvixContracts2.Stream.Events.Latest.Request.GetQuery) async throws(Svix.Failure) -> Svix.LatestEventsOut
        }
    }
}

extension SvixContracts2.Stream.Events.Latest: HTTP.Interface {}

extension SvixContracts2.Stream.Events.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "events/latest"
        HTTP.Query.form(SvixContracts2.Stream.Events.Latest.Request.GetQuery.self)
    }
}

extension SvixContracts2.Stream.Events.Latest {
    public enum Request {}
}

extension SvixContracts2.Stream.Events.Latest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?

        public init(limit: UInt64? = nil) {
            self.limit = limit
        }
    }
}
