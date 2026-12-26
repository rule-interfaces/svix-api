public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization: Organization.Interface, Sendable {
        public protocol Interface {
            var member: SvixContracts1.Management.Organization.Member { get }
        }
    }
}

extension SvixContracts1.Management.Organization: HTTP.Interface {}
