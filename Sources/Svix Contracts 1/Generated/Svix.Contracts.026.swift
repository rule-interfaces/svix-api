public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var appPortalAccess: SvixContracts1.Auth.AppPortalAccess { get }
            var whoami: SvixContracts1.Auth.Whoami { get }
            var logout: SvixContracts1.Auth.Logout { get }
            var app: SvixContracts1.Auth.App { get }
            var orgGroupAdminToken: SvixContracts1.Auth.OrgGroupAdminToken { get }
            var dashboard: SvixContracts1.Auth.Dashboard { get }
            var streamPortalAccess: SvixContracts1.Auth.StreamPortalAccess { get }
            var streamLogout: SvixContracts1.Auth.StreamLogout { get }
            var stream: SvixContracts1.Auth.Stream { get }
            var oneTimeToken: SvixContracts1.Auth.OneTimeToken { get }
        }
    }
}

extension SvixContracts1.Auth: HTTP.Interface {}
