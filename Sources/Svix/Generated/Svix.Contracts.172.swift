extension Svix.Path {
    public struct Management: Sendable {
        let contract: Svix.API
        public var authentication: Svix.Path.Management.Authentication { .init(contract: contract) }
        public var customDomain: Svix.Path.Management.CustomDomain { .init(contract: contract) }
        public var environment: Svix.Path.Management.Environment { .init(contract: contract) }
        public var environmentSettings: Svix.Path.Management.EnvironmentSettings { .init(contract: contract) }
        public var organization: Svix.Path.Management.Organization { .init(contract: contract) }
        public func customDomain(_ customDomainId: String) -> Svix.Path.Management.CustomDomainStep { .init(contract: contract, customDomainId: customDomainId) }

        public struct Authentication: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ envId: String) -> Svix.Path.Management.Authentication.Item { .init(contract: contract, envId: envId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let envId: String
                public var apiToken: Svix.Path.Management.Authentication.Item.ApiToken { .init(contract: contract, envId: envId) }
                public func key(_ keyId: String) -> Svix.Path.Management.Authentication.Item.Key { .init(contract: contract, envId: envId, keyId: keyId) }

                public struct ApiToken: Sendable {
                    let contract: Svix.API
                    let envId: String
                    public func get(
                        limit: Int64? = nil,
                        iterator: String? = nil,
                        order: Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery.Order? = nil
                    ) async throws(Svix.Failure) -> Svix.ListResponseApiTokenCensoredOut {
                        try await self.contract.management.authentication.apiToken.get(
                            envId: self.envId,
                            Svix.API.Management.Authentication.ApiToken.Request.GetEnvIdQueryQuery(limit: limit, iterator: iterator, order: order)
                        )
                    }
                    public func create(
                        _ headers: Svix.API.Management.Authentication.ApiToken.Request.CreateHeaders,
                        _ request: Svix.API.Management.Authentication.ApiToken.Request.Create
                    ) async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.management.authentication.apiToken.create(envId: self.envId, headers, request) }
                }

                public struct Key: Sendable {
                    let contract: Svix.API
                    let envId: String
                    let keyId: String
                    public func expire(
                        _ headers: Svix.API.Management.Authentication.ApiToken.Request.ExpireHeaders,
                        _ request: Svix.API.Management.Authentication.ApiToken.Request.Expire
                    ) async throws(Svix.Failure) { try await self.contract.management.authentication.apiToken.expire(envId: self.envId, keyId: self.keyId, headers, request) }
                    public func get() async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut { try await self.contract.management.authentication.apiToken.get(envId: self.envId, keyId: self.keyId) }
                    public func replace(name: String) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut {
                        try await self.contract.management.authentication.apiToken.replace(
                            envId: self.envId,
                            keyId: self.keyId,
                            Svix.API.Management.Authentication.ApiToken.Request.Replace(name: name)
                        )
                    }
                    public func update(name: String? = nil, scopes: [String]? = nil) async throws(Svix.Failure) -> Svix.ApiTokenCensoredOut {
                        try await self.contract.management.authentication.apiToken.update(
                            envId: self.envId,
                            keyId: self.keyId,
                            Svix.API.Management.Authentication.ApiToken.Request.Update(name: name, scopes: scopes)
                        )
                    }
                }
            }
        }

        public struct CustomDomain: Sendable {
            let contract: Svix.API
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.Management.CustomDomain.Request.GetQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseCustomDomainOut {
                try await self.contract.management.customDomain.get(Svix.API.Management.CustomDomain.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(
                _ headers: Svix.API.Management.CustomDomain.Request.CreateHeaders,
                _ request: Svix.API.Management.CustomDomain.Request.Create
            ) async throws(Svix.Failure) -> Svix.CustomDomainOut { try await self.contract.management.customDomain.create(headers, request) }
        }

        public struct Environment: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ envId: String) -> Svix.Path.Management.Environment.Item { .init(contract: contract, envId: envId) }
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.Management.Environment.Request.GetQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseEnvironmentModelOut {
                try await self.contract.management.environment.get(Svix.API.Management.Environment.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(
                _ headers: Svix.API.Management.Environment.Request.CreateHeaders,
                _ request: Svix.API.Management.Environment.Request.Create
            ) async throws(Svix.Failure) -> Svix.EnvironmentModelOut { try await self.contract.management.environment.create(headers, request) }

            public struct Item: Sendable {
                let contract: Svix.API
                let envId: String
                public func get() async throws(Svix.Failure) -> Svix.EnvironmentModelOut { try await self.contract.management.environment.get(envId: self.envId) }
                public func replace(name: String) async throws(Svix.Failure) -> Svix.EnvironmentModelOut {
                    try await self.contract.management.environment.replace(envId: self.envId, Svix.API.Management.Environment.Request.Replace(name: name))
                }
                public func delete() async throws(Svix.Failure) { try await self.contract.management.environment.delete(envId: self.envId) }
            }
        }

        public struct EnvironmentSettings: Sendable {
            let contract: Svix.API
            public var customerOtel: Svix.Path.Management.EnvironmentSettings.CustomerOtel { .init(contract: contract) }
            public func get() async throws(Svix.Failure) -> Svix.SettingsInternalOut { try await self.contract.management.environmentSettings.get() }
            public func replace(
                retryPolicy: [Int64]? = nil,
                requireEndpointChannel: Bool? = nil,
                whitelabelHeaders: Bool? = nil,
                sendSvixWebhookHeaders: Bool? = nil,
                enableMsgAtmptLog: Bool? = nil,
                enableOtlp: Bool? = nil,
                customColor: String? = nil,
                customLogoUrl: String? = nil,
                customThemeOverride: Svix.CustomThemeOverride? = nil,
                customStringsOverride: Svix.CustomStringsOverride? = nil,
                customBaseFontSize: Int64? = nil,
                customFontFamily: String? = nil,
                customFontFamilyUrl: String? = nil,
                customFontStack: String? = nil,
                disableEndpointOnFailure: Bool? = nil,
                displayName: String? = nil,
                eventCatalogPublished: Bool? = nil,
                enforceHttps: Bool? = nil,
                enableChannels: Bool? = nil,
                enableMessageStream: Bool? = nil,
                advancedDestinations: [Svix.API.Management.EnvironmentSettings.Request.Replace.AdvancedDestinations]? = nil,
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
                applicationAlertEvents: [Svix.API.Management.EnvironmentSettings.Request.Replace.ApplicationAlertEvents]? = nil,
                applicationAlertsDashboardUrl: String? = nil,
                applicationAlertsLogoUrl: String? = nil,
                showFeatureTooltips: Bool? = nil,
                webhooksAutoConfig: Bool? = nil,
                endpointsPerAppLimit: Int64? = nil,
                channelsPerEndpointLimit: Int64? = nil,
                mcpToken: Bool? = nil
            ) async throws(Svix.Failure) -> Svix.SettingsInternalUpdateOut {
                try await self.contract.management.environmentSettings.replace(
                    Svix.API.Management.EnvironmentSettings.Request.Replace(
                        retryPolicy: retryPolicy,
                        requireEndpointChannel: requireEndpointChannel,
                        whitelabelHeaders: whitelabelHeaders,
                        sendSvixWebhookHeaders: sendSvixWebhookHeaders,
                        enableMsgAtmptLog: enableMsgAtmptLog,
                        enableOtlp: enableOtlp,
                        customColor: customColor,
                        customLogoUrl: customLogoUrl,
                        customThemeOverride: customThemeOverride,
                        customStringsOverride: customStringsOverride,
                        customBaseFontSize: customBaseFontSize,
                        customFontFamily: customFontFamily,
                        customFontFamilyUrl: customFontFamilyUrl,
                        customFontStack: customFontStack,
                        disableEndpointOnFailure: disableEndpointOnFailure,
                        displayName: displayName,
                        eventCatalogPublished: eventCatalogPublished,
                        enforceHttps: enforceHttps,
                        enableChannels: enableChannels,
                        enableMessageStream: enableMessageStream,
                        advancedDestinations: advancedDestinations,
                        readOnly: readOnly,
                        enableIntegrationManagement: enableIntegrationManagement,
                        enableTransformations: enableTransformations,
                        requireEndpointFilterTypes: requireEndpointFilterTypes,
                        enableEndpointOauthConfig: enableEndpointOauthConfig,
                        enableEndpointMtlsConfig: enableEndpointMtlsConfig,
                        colorPaletteLight: colorPaletteLight,
                        colorPaletteDark: colorPaletteDark,
                        showUseSvixPlay: showUseSvixPlay,
                        wipeSuccessfulPayload: wipeSuccessfulPayload,
                        enableApplicationAlerts: enableApplicationAlerts,
                        applicationAlertEvents: applicationAlertEvents,
                        applicationAlertsDashboardUrl: applicationAlertsDashboardUrl,
                        applicationAlertsLogoUrl: applicationAlertsLogoUrl,
                        showFeatureTooltips: showFeatureTooltips,
                        webhooksAutoConfig: webhooksAutoConfig,
                        endpointsPerAppLimit: endpointsPerAppLimit,
                        channelsPerEndpointLimit: channelsPerEndpointLimit,
                        mcpToken: mcpToken
                    )
                )
            }
            public func update(
                customColor: String? = nil,
                customLogoUrl: String? = nil,
                customThemeOverride: Svix.CustomThemeOverride? = nil,
                customStringsOverride: Svix.CustomStringsOverride? = nil,
                customBaseFontSize: Int64? = nil,
                customFontFamily: String? = nil,
                customFontFamilyUrl: String? = nil,
                customFontStack: String? = nil,
                disableEndpointOnFailure: Bool? = nil,
                displayName: String? = nil,
                enableChannels: Bool? = nil,
                enableEndpointMtlsConfig: Bool? = nil,
                enableEndpointOauthConfig: Bool? = nil,
                enableIntegrationManagement: Bool? = nil,
                enableMessageStream: Bool? = nil,
                advancedDestinations: [Svix.API.Management.EnvironmentSettings.Request.Update.AdvancedDestinations]? = nil,
                ipAllowlist: [String]? = nil,
                enableMsgAtmptLog: Bool? = nil,
                enableOtlp: Bool? = nil,
                enableTransformations: Bool? = nil,
                enforceHttps: Bool? = nil,
                eventCatalogPublished: Bool? = nil,
                readOnly: Bool? = nil,
                requireEndpointChannel: Bool? = nil,
                requireEndpointFilterTypes: Bool? = nil,
                retryPolicy: [Int64]? = nil,
                whitelabelHeaders: Bool? = nil,
                sendSvixWebhookHeaders: Bool? = nil,
                colorPaletteLight: Svix.CustomColorPalette? = nil,
                colorPaletteDark: Svix.CustomColorPalette? = nil,
                showUseSvixPlay: Bool? = nil,
                wipeSuccessfulPayload: Bool? = nil,
                enableApplicationAlerts: Bool? = nil,
                applicationAlertEvents: [Svix.API.Management.EnvironmentSettings.Request.Update.ApplicationAlertEvents]? = nil,
                applicationAlertsDashboardUrl: String? = nil,
                applicationAlertsLogoUrl: String? = nil,
                showFeatureTooltips: Bool? = nil,
                webhooksAutoConfig: Bool? = nil,
                endpointsPerAppLimit: Int64? = nil,
                channelsPerEndpointLimit: Int64? = nil,
                mcpToken: Bool? = nil
            ) async throws(Svix.Failure) -> Svix.SettingsInternalOut {
                try await self.contract.management.environmentSettings.update(
                    Svix.API.Management.EnvironmentSettings.Request.Update(
                        customColor: customColor,
                        customLogoUrl: customLogoUrl,
                        customThemeOverride: customThemeOverride,
                        customStringsOverride: customStringsOverride,
                        customBaseFontSize: customBaseFontSize,
                        customFontFamily: customFontFamily,
                        customFontFamilyUrl: customFontFamilyUrl,
                        customFontStack: customFontStack,
                        disableEndpointOnFailure: disableEndpointOnFailure,
                        displayName: displayName,
                        enableChannels: enableChannels,
                        enableEndpointMtlsConfig: enableEndpointMtlsConfig,
                        enableEndpointOauthConfig: enableEndpointOauthConfig,
                        enableIntegrationManagement: enableIntegrationManagement,
                        enableMessageStream: enableMessageStream,
                        advancedDestinations: advancedDestinations,
                        ipAllowlist: ipAllowlist,
                        enableMsgAtmptLog: enableMsgAtmptLog,
                        enableOtlp: enableOtlp,
                        enableTransformations: enableTransformations,
                        enforceHttps: enforceHttps,
                        eventCatalogPublished: eventCatalogPublished,
                        readOnly: readOnly,
                        requireEndpointChannel: requireEndpointChannel,
                        requireEndpointFilterTypes: requireEndpointFilterTypes,
                        retryPolicy: retryPolicy,
                        whitelabelHeaders: whitelabelHeaders,
                        sendSvixWebhookHeaders: sendSvixWebhookHeaders,
                        colorPaletteLight: colorPaletteLight,
                        colorPaletteDark: colorPaletteDark,
                        showUseSvixPlay: showUseSvixPlay,
                        wipeSuccessfulPayload: wipeSuccessfulPayload,
                        enableApplicationAlerts: enableApplicationAlerts,
                        applicationAlertEvents: applicationAlertEvents,
                        applicationAlertsDashboardUrl: applicationAlertsDashboardUrl,
                        applicationAlertsLogoUrl: applicationAlertsLogoUrl,
                        showFeatureTooltips: showFeatureTooltips,
                        webhooksAutoConfig: webhooksAutoConfig,
                        endpointsPerAppLimit: endpointsPerAppLimit,
                        channelsPerEndpointLimit: channelsPerEndpointLimit,
                        mcpToken: mcpToken
                    )
                )
            }

            public struct CustomerOtel: Sendable {
                let contract: Svix.API
                public var test: Svix.Path.Management.EnvironmentSettings.CustomerOtel.Test { .init(contract: contract) }
                public func get() async throws(Svix.Failure) -> Svix.OtelConfigOut { try await self.contract.management.environmentSettings.customerOtel.get() }
                public func replace(url: String, additionalHeaders: [String: String]? = nil) async throws(Svix.Failure) {
                    try await self.contract.management.environmentSettings.customerOtel.replace(
                        Svix.API.Management.EnvironmentSettings.CustomerOtel.Request.Replace(url: url, additionalHeaders: additionalHeaders)
                    )
                }
                public func delete() async throws(Svix.Failure) { try await self.contract.management.environmentSettings.customerOtel.delete() }

                public struct Test: Sendable {
                    let contract: Svix.API
                    public func create(
                        _ headers: Svix.API.Management.EnvironmentSettings.CustomerOtel.Test.Request.CreateHeaders,
                        _ request: Svix.API.Management.EnvironmentSettings.CustomerOtel.Test.Request.Create
                    ) async throws(Svix.Failure) { try await self.contract.management.environmentSettings.customerOtel.test.create(headers, request) }
                }
            }
        }

        public struct Organization: Sendable {
            let contract: Svix.API
            public var member: Svix.Path.Management.Organization.Member { .init(contract: contract) }

            public struct Member: Sendable {
                let contract: Svix.API
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    order: Svix.API.Management.Organization.Member.Request.GetQuery.Order? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseOrganizationMemberOut {
                    try await self.contract.management.organization.member.get(Svix.API.Management.Organization.Member.Request.GetQuery(limit: limit, iterator: iterator, order: order))
                }
            }
        }

        public struct CustomDomainStep: Sendable {
            let contract: Svix.API
            let customDomainId: String
            public func get() async throws(Svix.Failure) -> Svix.CustomDomainOut { try await self.contract.management.customDomain.get(customDomainId: self.customDomainId) }
            public func delete() async throws(Svix.Failure) { try await self.contract.management.customDomain.delete(customDomainId: self.customDomainId) }
            public func disable(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.CustomDomainOut {
                try await self.contract.management.customDomain.disable(customDomainId: self.customDomainId, Svix.API.Management.CustomDomain.Request.DisableHeaders(idempotencyKey: idempotencyKey))
            }
            public func enable(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.CustomDomainOut {
                try await self.contract.management.customDomain.enable(customDomainId: self.customDomainId, Svix.API.Management.CustomDomain.Request.EnableHeaders(idempotencyKey: idempotencyKey))
            }
        }
    }
}
