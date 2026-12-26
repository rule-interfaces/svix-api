public import Coder
public import IETF_RFC_3986
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.OperationalWebhook {
    public struct EndpointStep: Sendable {
        package let contract: SvixContracts.API
        package let endpointId: String
    }
}

extension Svix.Path.OperationalWebhook {
    public func endpoint(_ endpointId: String) -> Svix.Path.OperationalWebhook.EndpointStep { .init(contract: contract, endpointId: endpointId) }
}

extension Svix.Path.OperationalWebhook.EndpointStep {
    public func get() async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut { try await self.contract.operationalWebhook.endpoint.get(endpointId: self.endpointId) }

    public func replace(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [String]? = nil,
        metadata: [String: String]? = nil
    ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut {
        try await self.contract.operationalWebhook.endpoint.replace(
            endpointId: self.endpointId,
            SvixContracts2.OperationalWebhook.Endpoint.Request.Replace(
                url: url,
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                disabled: disabled,
                eventTypes: eventTypes,
                metadata: metadata
            )
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.operationalWebhook.endpoint.delete(endpointId: self.endpointId) }
}
