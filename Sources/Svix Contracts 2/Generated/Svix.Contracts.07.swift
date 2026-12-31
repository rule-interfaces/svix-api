public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.EventType {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            var openapi: SvixContracts2.EventType.Import.Openapi { get }
        }
    }
}

extension SvixContracts2.EventType.Import: HTTP.Interface {}
