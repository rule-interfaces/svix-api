public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AlertEmail: AlertEmail.Interface, Sendable {
        public protocol Interface {
            func update(streamId: String, _ request: Svix.API.Stream.AlertEmail.Request.Update) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Stream.AlertEmail: HTTP.Interface {}

extension Svix.API.Stream.AlertEmail.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        "alert-email"
        HTTP.Body.json(Svix.API.Stream.AlertEmail.Request.Update.self)
    }
}

extension Svix.API.Stream.AlertEmail {
    public enum Request {}
}

extension Svix.API.Stream.AlertEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}
