public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environment: Environment.Interface, Sendable {
        public protocol Interface {
            var settings: SvixContracts2.Environment.Settings { get }
            var export: SvixContracts2.Environment.Export { get }
            var `import`: SvixContracts2.Environment.Import { get }
        }
    }
}

extension SvixContracts2.Environment: HTTP.Interface {}
