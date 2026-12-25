public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Management {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authentication: Authentication.Interface, Sendable {
        public protocol Interface {
            var apiToken: Svix.API.Management.Authentication.ApiToken { get }
        }
    }
}

extension Svix.API.Management.Authentication: HTTP.Interface {}
