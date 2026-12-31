public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentSettingsOut: Hashable, Sendable, JSON.Coded {
        @Named("customColor")
        public var customColor: String?
        @Named("logoUrl")
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("customLogoUrl")
        public var customLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("customFontFamily")
        public var customFontFamily: String?
        @Named("customFontFamilyUrl")
        public var customFontFamilyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("customFontStack")
        public var customFontStack: String?
        @Named("customThemeOverride")
        public var customThemeOverride: Svix.CustomThemeOverride?
        @Named("customStringsOverride")
        public var customStringsOverride: Svix.CustomStringsOverride?
        @Named("displayName")
        public var displayName: String?
        @Named("enableChannels")
        public var enableChannels: Bool?
        @Named("enableMessageTags")
        public var enableMessageTags: Bool?
        @Named("enableMessageStream")
        public var enableMessageStream: Bool?
        @Named("enableIntegrationManagement")
        public var enableIntegrationManagement: Bool?
        @Named("enableTransformations")
        public var enableTransformations: Bool?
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
        @Named("showSvixBrandFooter")
        public var showSvixBrandFooter: Bool?
        @Named("wipeSuccessfulPayload")
        public var wipeSuccessfulPayload: Bool?
        @Named("showFeatureTooltips")
        public var showFeatureTooltips: Bool?
        @Named("advancedDestinations")
        public var advancedDestinations: [Svix.EnvironmentSettingsOut.AdvancedDestinations]?

        @inline(never)
        public init(
            customColor: String? = nil,
            logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            customLogoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            customFontFamily: String? = nil,
            customFontFamilyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            customFontStack: String? = nil,
            customThemeOverride: Svix.CustomThemeOverride? = nil,
            customStringsOverride: Svix.CustomStringsOverride? = nil,
            displayName: String? = nil,
            enableChannels: Bool? = nil,
            enableMessageTags: Bool? = nil,
            enableMessageStream: Bool? = nil,
            enableIntegrationManagement: Bool? = nil,
            enableTransformations: Bool? = nil,
            enableEndpointOauthConfig: Bool? = nil,
            enableEndpointMtlsConfig: Bool? = nil,
            colorPaletteLight: Svix.CustomColorPalette? = nil,
            colorPaletteDark: Svix.CustomColorPalette? = nil,
            showUseSvixPlay: Bool? = nil,
            showSvixBrandFooter: Bool? = nil,
            wipeSuccessfulPayload: Bool? = nil,
            showFeatureTooltips: Bool? = nil,
            advancedDestinations: [Svix.EnvironmentSettingsOut.AdvancedDestinations]? = nil
        ) {
            self.customColor = customColor
            self.logoUrl = logoUrl
            self.customLogoUrl = customLogoUrl
            self.customFontFamily = customFontFamily
            self.customFontFamilyUrl = customFontFamilyUrl
            self.customFontStack = customFontStack
            self.customThemeOverride = customThemeOverride
            self.customStringsOverride = customStringsOverride
            self.displayName = displayName
            self.enableChannels = enableChannels
            self.enableMessageTags = enableMessageTags
            self.enableMessageStream = enableMessageStream
            self.enableIntegrationManagement = enableIntegrationManagement
            self.enableTransformations = enableTransformations
            self.enableEndpointOauthConfig = enableEndpointOauthConfig
            self.enableEndpointMtlsConfig = enableEndpointMtlsConfig
            self.colorPaletteLight = colorPaletteLight
            self.colorPaletteDark = colorPaletteDark
            self.showUseSvixPlay = showUseSvixPlay
            self.showSvixBrandFooter = showSvixBrandFooter
            self.wipeSuccessfulPayload = wipeSuccessfulPayload
            self.showFeatureTooltips = showFeatureTooltips
            self.advancedDestinations = advancedDestinations
        }
    }
}

extension Svix.EnvironmentSettingsOut.AdvancedDestinations {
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

extension Svix.EnvironmentSettingsOut {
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
