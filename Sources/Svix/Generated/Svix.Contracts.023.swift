public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var appPortalAccess: Svix.API.Auth.AppPortalAccess { get }
            var whoami: Svix.API.Auth.Whoami { get }
            var logout: Svix.API.Auth.Logout { get }
            var app: Svix.API.Auth.App { get }
            var orgGroupAdminToken: Svix.API.Auth.OrgGroupAdminToken { get }
            var dashboard: Svix.API.Auth.Dashboard { get }
            var streamPortalAccess: Svix.API.Auth.StreamPortalAccess { get }
            var streamLogout: Svix.API.Auth.StreamLogout { get }
            var stream: Svix.API.Auth.Stream { get }
            var oneTimeToken: Svix.API.Auth.OneTimeToken { get }
        }
    }
}

extension Svix.API.Auth: HTTP.Interface {}
