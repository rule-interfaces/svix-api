public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsInternalOut: Hashable, Sendable, JSON.Coded {
        @Named("showSvixBrandFooter")
        public var showSvixBrandFooter: Bool?
        @Named("whitelabelLogo")
        public var whitelabelLogo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ipAllowlist")
        public var ipAllowlist: [String]?
        @Named("retryPolicy")
        public var retryPolicy: [Int32]?
        @Named("requireEndpointChannel")
        public var requireEndpointChannel: Bool?
        @Named("whitelabelHeaders")
        public var whitelabelHeaders: Bool?
        @Named("sendSvixWebhookHeaders")
        public var sendSvixWebhookHeaders: Bool?
        @Named("enableMsgAtmptLog")
        public var enableMsgAtmptLog: Bool?
        @Named("enableOtlp")
        public var enableOtlp: Bool?
        @Named("customColor")
        public var customColor: String?
        @Named("customLogoUrl")
        public var customLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("customThemeOverride")
        public var customThemeOverride: Svix.CustomThemeOverride?
        @Named("customStringsOverride")
        public var customStringsOverride: Svix.CustomStringsOverride?
        @Named("customBaseFontSize")
        public var customBaseFontSize: Int64?
        @Named("customFontFamily")
        public var customFontFamily: String?
        @Named("customFontFamilyUrl")
        public var customFontFamilyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("customFontStack")
        public var customFontStack: String?
        @Named("disableEndpointOnFailure")
        public var disableEndpointOnFailure: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("eventCatalogPublished")
        public var eventCatalogPublished: Bool?
        @Named("enforceHttps")
        public var enforceHttps: Bool?
        @Named("enableChannels")
        public var enableChannels: Bool?
        @Named("enableMessageStream")
        public var enableMessageStream: Bool?
        @Named("advancedDestinations")
        public var advancedDestinations: [Svix.SettingsInternalOut.AdvancedDestinations]?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("enableIntegrationManagement")
        public var enableIntegrationManagement: Bool?
        @Named("enableTransformations")
        public var enableTransformations: Bool?
        @Named("requireEndpointFilterTypes")
        public var requireEndpointFilterTypes: Bool?
        @Named("enableEndpointOauthConfig")
        public var enableEndpointOauthConfig: Bool?
        @Named("enableEndpointMtlsConfig")
        public var enableEndpointMtlsConfig: Bool?
        @Named("colorPaletteLight")
        public var colorPaletteLight: Svix.CustomColorPalette?
        @Named("colorPaletteDark")
        public var colorPaletteDark: Svix.CustomColorPalette?
        @Named("showUseSvixPlay")
        public var showUseSvixPlay: Bool?
        @Named("wipeSuccessfulPayload")
        public var wipeSuccessfulPayload: Bool?
        @Named("enableApplicationAlerts")
        public var enableApplicationAlerts: Bool?
        @Named("applicationAlertEvents")
        public var applicationAlertEvents: [Svix.SettingsInternalOut.ApplicationAlertEvents]?
        @Named("applicationAlertsDashboardUrl")
        public var applicationAlertsDashboardUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("applicationAlertsLogoUrl")
        public var applicationAlertsLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("showFeatureTooltips")
        public var showFeatureTooltips: Bool?
        @Named("webhooksAutoConfig")
        public var webhooksAutoConfig: Bool?
        @Named("endpointsPerAppLimit")
        public var endpointsPerAppLimit: UInt32?
        @Named("channelsPerEndpointLimit")
        public var channelsPerEndpointLimit: UInt32?
        @Named("mcpToken")
        public var mcpToken: Bool?

        @inline(never)
        public init(
            showSvixBrandFooter: Bool? = nil,
            whitelabelLogo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ipAllowlist: [String]? = nil,
            retryPolicy: [Int32]? = nil,
            requireEndpointChannel: Bool? = nil,
            whitelabelHeaders: Bool? = nil,
            sendSvixWebhookHeaders: Bool? = nil,
            enableMsgAtmptLog: Bool? = nil,
            enableOtlp: Bool? = nil,
            customColor: String? = nil,
            customLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            customThemeOverride: Svix.CustomThemeOverride? = nil,
            customStringsOverride: Svix.CustomStringsOverride? = nil,
            customBaseFontSize: Int64? = nil,
            customFontFamily: String? = nil,
            customFontFamilyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            customFontStack: String? = nil,
            disableEndpointOnFailure: Bool? = nil,
            displayName: String? = nil,
            eventCatalogPublished: Bool? = nil,
            enforceHttps: Bool? = nil,
            enableChannels: Bool? = nil,
            enableMessageStream: Bool? = nil,
            advancedDestinations: [Svix.SettingsInternalOut.AdvancedDestinations]? = nil,
            readOnly: Bool? = nil,
            enableIntegrationManagement: Bool? = nil,
            enableTransformations: Bool? = nil,
            requireEndpointFilterTypes: Bool? = nil,
            enableEndpointOauthConfig: Bool? = nil,
            enableEndpointMtlsConfig: Bool? = nil,
            colorPaletteLight: Svix.CustomColorPalette? = nil,
            colorPaletteDark: Svix.CustomColorPalette? = nil,
            showUseSvixPlay: Bool? = nil,
            wipeSuccessfulPayload: Bool? = nil,
            enableApplicationAlerts: Bool? = nil,
            applicationAlertEvents: [Svix.SettingsInternalOut.ApplicationAlertEvents]? = nil,
            applicationAlertsDashboardUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            applicationAlertsLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            showFeatureTooltips: Bool? = nil,
            webhooksAutoConfig: Bool? = nil,
            endpointsPerAppLimit: UInt32? = nil,
            channelsPerEndpointLimit: UInt32? = nil,
            mcpToken: Bool? = nil
        ) {
            self.showSvixBrandFooter = showSvixBrandFooter
            self.whitelabelLogo = whitelabelLogo
            self.ipAllowlist = ipAllowlist
            self.retryPolicy = retryPolicy
            self.requireEndpointChannel = requireEndpointChannel
            self.whitelabelHeaders = whitelabelHeaders
            self.sendSvixWebhookHeaders = sendSvixWebhookHeaders
            self.enableMsgAtmptLog = enableMsgAtmptLog
            self.enableOtlp = enableOtlp
            self.customColor = customColor
            self.customLogoUrl = customLogoUrl
            self.customThemeOverride = customThemeOverride
            self.customStringsOverride = customStringsOverride
            self.customBaseFontSize = customBaseFontSize
            self.customFontFamily = customFontFamily
            self.customFontFamilyUrl = customFontFamilyUrl
            self.customFontStack = customFontStack
            self.disableEndpointOnFailure = disableEndpointOnFailure
            self.displayName = displayName
            self.eventCatalogPublished = eventCatalogPublished
            self.enforceHttps = enforceHttps
            self.enableChannels = enableChannels
            self.enableMessageStream = enableMessageStream
            self.advancedDestinations = advancedDestinations
            self.readOnly = readOnly
            self.enableIntegrationManagement = enableIntegrationManagement
            self.enableTransformations = enableTransformations
            self.requireEndpointFilterTypes = requireEndpointFilterTypes
            self.enableEndpointOauthConfig = enableEndpointOauthConfig
            self.enableEndpointMtlsConfig = enableEndpointMtlsConfig
            self.colorPaletteLight = colorPaletteLight
            self.colorPaletteDark = colorPaletteDark
            self.showUseSvixPlay = showUseSvixPlay
            self.wipeSuccessfulPayload = wipeSuccessfulPayload
            self.enableApplicationAlerts = enableApplicationAlerts
            self.applicationAlertEvents = applicationAlertEvents
            self.applicationAlertsDashboardUrl = applicationAlertsDashboardUrl
            self.applicationAlertsLogoUrl = applicationAlertsLogoUrl
            self.showFeatureTooltips = showFeatureTooltips
            self.webhooksAutoConfig = webhooksAutoConfig
            self.endpointsPerAppLimit = endpointsPerAppLimit
            self.channelsPerEndpointLimit = channelsPerEndpointLimit
            self.mcpToken = mcpToken
        }
    }
}

extension Svix.SettingsInternalOut.AdvancedDestinations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "poller": .poller
            case "http": .http
            case "amazonS3": .amazonS3
            case "azureBlobStorage": .azureBlobStorage
            case "googleCloudStorage": .googleCloudStorage
            case "googleCloudPubSub": .googleCloudPubSub
            case "sqs": .sqs
            case "sns": .sns
            case "bigQuery": .bigQuery
            case "clickhouse": .clickhouse
            case "eventBridge": .eventBridge
            case "snowflake": .snowflake
            case "rabbitMq": .rabbitMq
            case "redshift": .redshift
            case "otelTracing": .otelTracing
            case "postgres": .postgres
            case "elasticSearch": .elasticSearch
            case "postHog": .postHog
            case "segment": .segment
            case "azureServiceBus": .azureServiceBus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .poller: "poller"
        case .http: "http"
        case .amazonS3: "amazonS3"
        case .azureBlobStorage: "azureBlobStorage"
        case .googleCloudStorage: "googleCloudStorage"
        case .googleCloudPubSub: "googleCloudPubSub"
        case .sqs: "sqs"
        case .sns: "sns"
        case .bigQuery: "bigQuery"
        case .clickhouse: "clickhouse"
        case .eventBridge: "eventBridge"
        case .snowflake: "snowflake"
        case .rabbitMq: "rabbitMq"
        case .redshift: "redshift"
        case .otelTracing: "otelTracing"
        case .postgres: "postgres"
        case .elasticSearch: "elasticSearch"
        case .postHog: "postHog"
        case .segment: "segment"
        case .azureServiceBus: "azureServiceBus"
        case .other(let value): value
        }
    }
}

extension Svix.SettingsInternalOut.ApplicationAlertEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endpoint.disabled": .endpointDisabled
            case "message.attempt.exhausted": .messageAttemptExhausted
            case "stream.sink.disabled": .streamSinkDisabled
            case "endpoint.response.status_code": .endpointResponseStatusCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endpointDisabled: "endpoint.disabled"
        case .messageAttemptExhausted: "message.attempt.exhausted"
        case .streamSinkDisabled: "stream.sink.disabled"
        case .endpointResponseStatusCode: "endpoint.response.status_code"
        case .other(let value): value
        }
    }
}

extension Svix.SettingsInternalOut {
    public enum AdvancedDestinations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poller
        case http
        case amazonS3
        case azureBlobStorage
        case googleCloudStorage
        case googleCloudPubSub
        case sqs
        case sns
        case bigQuery
        case clickhouse
        case eventBridge
        case snowflake
        case rabbitMq
        case redshift
        case otelTracing
        case postgres
        case elasticSearch
        case postHog
        case segment
        case azureServiceBus
        case other(String)
    }
}

extension Svix.SettingsInternalOut {
    public enum ApplicationAlertEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endpointDisabled
        case messageAttemptExhausted
        case streamSinkDisabled
        case endpointResponseStatusCode
        case other(String)
    }
}
