public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authentication: Authentication.Interface, Sendable {
        public protocol Interface {
            var apiKey: SvixContracts1.Management.Authentication.ApiKey { get }
        }
    }
}

extension SvixContracts1.Management.Authentication: HTTP.Interface {}
