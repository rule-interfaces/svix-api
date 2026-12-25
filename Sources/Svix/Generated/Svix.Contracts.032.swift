public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Management {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization: Organization.Interface, Sendable {
        public protocol Interface {
            var member: Svix.API.Management.Organization.Member { get }
        }
    }
}

extension Svix.API.Management.Organization: HTTP.Interface {}

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Management: Management.Interface, Sendable {
        public protocol Interface {
            var authentication: Svix.API.Management.Authentication { get }
            var customDomain: Svix.API.Management.CustomDomain { get }
            var environment: Svix.API.Management.Environment { get }
            var environmentSettings: Svix.API.Management.EnvironmentSettings { get }
            var organization: Svix.API.Management.Organization { get }
        }
    }
}

extension Svix.API.Management: HTTP.Interface {}
