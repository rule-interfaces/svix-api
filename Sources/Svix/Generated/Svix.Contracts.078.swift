public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App.Integration {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.App.Integration.Key.Rotate { get }
        }
    }
}

extension Svix.API.App.Integration.Key: HTTP.Interface {}
