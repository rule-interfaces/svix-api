public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stream.Transformations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var simulate: SvixContracts2.Stream.Transformations.V2.Simulate { get }
        }
    }
}

extension SvixContracts2.Stream.Transformations.V2: HTTP.Interface {}
