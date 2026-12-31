public import JSON
import Svix_Contracts_2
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
        code: String,
        eventType: String,
        payload: JSON,
        channels: [String]? = nil,
        variables: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.TransformationSimulateOut {
        try await self.contract.connector.simulate.create(
            SvixContracts2.Connector.Simulate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Connector.Simulate.Request.Create(code: code, eventType: eventType, payload: payload, channels: channels, variables: variables)
        )
    }
}
