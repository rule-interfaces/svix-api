public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AlertEmail: AlertEmail.Interface, Sendable {
        public protocol Interface {
            func update(streamId: String, _ request: SvixContracts2.Stream.AlertEmail.Request.Update) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Stream.AlertEmail: HTTP.Interface {}

extension SvixContracts2.Stream.AlertEmail.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v1/stream/event-type/{}")
        "api/v1/stream"
        \.streamId
        "alert-email"
        HTTP.Body.json(SvixContracts2.Stream.AlertEmail.Request.Update.self)
    }
}

extension SvixContracts2.Stream.AlertEmail {
    public enum Request {}
}

extension SvixContracts2.Stream.AlertEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}
