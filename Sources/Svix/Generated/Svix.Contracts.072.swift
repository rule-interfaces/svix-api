import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stats.Endpoint {
    public struct Count: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stats.Endpoint {
    public var count: Svix.Path.Stats.Endpoint.Count { .init(contract: contract) }
}

extension Svix.Path.Stats.Endpoint.Count {
    public func get(excludeSvixPlay: Bool? = nil) async throws(Svix.Failure) -> Svix.EndpointCountOut {
        try await self.contract.stats.endpoint.count.get(SvixContracts2.Stats.Endpoint.Count.Request.GetQuery(excludeSvixPlay: excludeSvixPlay))
    }
}
