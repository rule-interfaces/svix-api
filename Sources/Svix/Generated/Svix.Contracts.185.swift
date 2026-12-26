public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.AutoconfigStep {
    public struct Destination: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let autoconfigId: String
    }
}

extension Svix.Path.AppStep.AutoconfigStep {
    public var destination: Svix.Path.AppStep.AutoconfigStep.Destination { .init(contract: contract, appId: appId, autoconfigId: autoconfigId) }
}

extension Svix.Path.AppStep.AutoconfigStep.Destination {
    public func replace(
        type: SvixContracts1.App.Autoconfig.Destination.Request.Replace.TypeValue,
        uid: String? = nil,
        status: SvixContracts1.App.Autoconfig.Destination.Request.Replace.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts1.App.Autoconfig.Destination.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> Svix.DestinationOut {
        try await self.contract.app.autoconfig.destination.replace(
            appId: self.appId,
            autoconfigId: self.autoconfigId,
            SvixContracts1.App.Autoconfig.Destination.Request.Replace(
                type: type,
                uid: uid,
                status: status,
                batchSize: batchSize,
                maxWaitSecs: maxWaitSecs,
                eventTypes: eventTypes,
                channels: channels,
                metadata: metadata,
                config: config
            )
        )
    }
}
