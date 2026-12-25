public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inbound: Inbound.Interface, Sendable {
        public protocol Interface {
            var rotateUrl: Svix.API.App.Inbound.RotateUrl { get }
        }
    }
}

extension Svix.API.App.Inbound: HTTP.Interface {}
