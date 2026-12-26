public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AlertEmail: AlertEmail.Interface, Sendable {
        public protocol Interface {
            func update(appId: String, _ request: SvixContracts1.App.AlertEmail.Request.Update) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.AlertEmail: HTTP.Interface {}

extension SvixContracts1.App.AlertEmail.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "alert-email"
        HTTP.Body.json(SvixContracts1.App.AlertEmail.Request.Update.self)
    }
}

extension SvixContracts1.App.AlertEmail {
    public enum Request {}
}

extension SvixContracts1.App.AlertEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}
