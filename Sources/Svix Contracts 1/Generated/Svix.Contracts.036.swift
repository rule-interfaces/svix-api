public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Management: Management.Interface, Sendable {
        public protocol Interface {
            var authentication: SvixContracts1.Management.Authentication { get }
            var customDomain: SvixContracts1.Management.CustomDomain { get }
            var environment: SvixContracts1.Management.Environment { get }
            var environmentSettings: SvixContracts1.Management.EnvironmentSettings { get }
            var organization: SvixContracts1.Management.Organization { get }
        }
    }
}

extension SvixContracts1.Management: HTTP.Interface {}
