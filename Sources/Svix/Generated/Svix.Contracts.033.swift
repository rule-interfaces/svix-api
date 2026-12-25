public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AlertEmail: AlertEmail.Interface, Sendable {
        public protocol Interface {
            func update(appId: String, _ request: Svix.API.App.AlertEmail.Request.Update) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.AlertEmail: HTTP.Interface {}

extension Svix.API.App.AlertEmail.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "alert-email"
        HTTP.Body.json(Svix.API.App.AlertEmail.Request.Update.self)
    }
}

extension Svix.API.App.AlertEmail {
    public enum Request {}
}

extension Svix.API.App.AlertEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}
