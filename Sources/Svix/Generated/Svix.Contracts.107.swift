public import Svix_Types

extension Svix.Path.Ingest.SourceStep {
    public struct Token: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
    }
}

extension Svix.Path.Ingest.SourceStep {
    public var token: Svix.Path.Ingest.SourceStep.Token { .init(contract: contract, sourceId: sourceId) }
}
