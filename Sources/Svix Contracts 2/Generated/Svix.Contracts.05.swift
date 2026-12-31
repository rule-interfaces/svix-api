public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.EventType {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            var openapiJson: SvixContracts2.EventType.Export.OpenapiJson { get }
            var openapi: SvixContracts2.EventType.Export.Openapi { get }
        }
    }
}

extension SvixContracts2.EventType.Export: HTTP.Interface {}
