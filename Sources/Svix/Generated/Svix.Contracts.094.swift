public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Connector {
    public struct Simulate: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Connector {
    public var simulate: Svix.Path.Connector.Simulate { .init(contract: contract) }
}

extension Svix.Path.Connector.Simulate {
    public func create(
        _ headers: SvixContracts2.Connector.Simulate.Request.CreateHeaders,
        _ request: SvixContracts2.Connector.Simulate.Request.Create
    ) async throws(Svix.Failure) -> Svix.TransformationSimulateOut {
        try await self.contract.connector.simulate.create(headers, request)
    }
}
