#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Svix_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SvixContracts1.Auth.AppPortalAccess.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.AppPortalAccess.Update.route) }
            Self.record("SvixContracts1.Auth.Whoami.Get.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Whoami.Get.route) }
            Self.record("SvixContracts1.Auth.Logout.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Logout.Create.route) }
            Self.record("SvixContracts1.Auth.App.Poller.Token.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.Auth.App.Poller.Token.Rotate.Create.route) }
            Self.record("SvixContracts1.Auth.App.Poller.Token.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.Auth.App.Poller.Token.Get.route) }
            Self.record("SvixContracts1.Auth.App.McpToken.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.App.McpToken.Get.route) }
            Self.record("SvixContracts1.Auth.App.McpToken.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.App.McpToken.Create.route) }
            Self.record("SvixContracts1.Auth.App.McpToken.Delete.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.App.McpToken.Delete.route) }
            Self.record("SvixContracts1.Auth.App.ExpireAll.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.App.ExpireAll.route) }
            Self.record("SvixContracts1.Auth.App.CreateMessageToken.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.App.CreateMessageToken.route) }
            Self.record("SvixContracts1.Auth.OrgGroupAdminToken.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.OrgGroupAdminToken.Get.route) }
            Self.record("SvixContracts1.Auth.OrgGroupAdminToken.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.OrgGroupAdminToken.Create.route) }
            Self.record("SvixContracts1.Auth.OrgGroupAdminToken.Replace.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.OrgGroupAdminToken.Replace.route) }
            Self.record("SvixContracts1.Auth.OrgGroupAdminToken.Expire.route", expected: 4) { Benchmark.consume(SvixContracts1.Auth.OrgGroupAdminToken.Expire.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpToken.Get.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpToken.Get.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpToken.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpToken.Create.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpToken.Delete.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpToken.Delete.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpOauth.Client.Get.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpOauth.Client.Get.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpOauth.Consent.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpOauth.Consent.Create.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpOauth.Grant.Get.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpOauth.Grant.Get.route) }
            Self.record("SvixContracts1.Auth.Dashboard.McpOauth.Grant.Delete.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.Dashboard.McpOauth.Grant.Delete.route) }
            Self.record("SvixContracts1.Auth.StreamPortalAccess.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.StreamPortalAccess.Update.route) }
            Self.record("SvixContracts1.Auth.StreamLogout.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.StreamLogout.Create.route) }
            Self.record("SvixContracts1.Auth.Stream.Sink.Poller.Token.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.Auth.Stream.Sink.Poller.Token.Rotate.Create.route) }
            Self.record("SvixContracts1.Auth.Stream.Sink.Poller.Token.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.Auth.Stream.Sink.Poller.Token.Get.route) }
            Self.record("SvixContracts1.Auth.Stream.ExpireAll.route", expected: 3) { Benchmark.consume(SvixContracts1.Auth.Stream.ExpireAll.route) }
            Self.record("SvixContracts1.Auth.OneTimeToken.Exchange.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.OneTimeToken.Exchange.Create.route) }
            Self.record("SvixContracts1.Auth.OneTimeToken.Finalize.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.OneTimeToken.Finalize.Create.route) }
            Self.record("SvixContracts1.Auth.OneTimeToken.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Auth.OneTimeToken.Create.route) }
            Self.record("SvixContracts1.Management.Authentication.ApiKey.Expire.route", expected: 4) { Benchmark.consume(SvixContracts1.Management.Authentication.ApiKey.Expire.route) }
            Self.record("SvixContracts1.Management.Authentication.ApiKey.GetEnvIdKeyId.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.Authentication.ApiKey.GetEnvIdKeyId.route) }
            Self.record("SvixContracts1.Management.Authentication.ApiKey.Replace.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.Authentication.ApiKey.Replace.route) }
            Self.record("SvixContracts1.Management.Authentication.ApiKey.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.Authentication.ApiKey.Update.route) }
            Self.record("SvixContracts1.Management.Authentication.ApiKey.GetEnvIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.Authentication.ApiKey.GetEnvIdQuery.route) }
            Self.record("SvixContracts1.Management.Authentication.ApiKey.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.Authentication.ApiKey.Create.route) }
            Self.record("SvixContracts1.Management.CustomDomain.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.CustomDomain.GetQuery.route) }
            Self.record("SvixContracts1.Management.CustomDomain.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.CustomDomain.Create.route) }
            Self.record("SvixContracts1.Management.CustomDomain.GetCustomDomainId.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.CustomDomain.GetCustomDomainId.route) }
            Self.record("SvixContracts1.Management.CustomDomain.Delete.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.CustomDomain.Delete.route) }
            Self.record("SvixContracts1.Management.CustomDomain.Disable.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.CustomDomain.Disable.route) }
            Self.record("SvixContracts1.Management.CustomDomain.Enable.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.CustomDomain.Enable.route) }
            Self.record("SvixContracts1.Management.Environment.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.Environment.GetQuery.route) }
            Self.record("SvixContracts1.Management.Environment.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.Environment.Create.route) }
            Self.record("SvixContracts1.Management.Environment.GetEnvId.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.Environment.GetEnvId.route) }
            Self.record("SvixContracts1.Management.Environment.Replace.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.Environment.Replace.route) }
            Self.record("SvixContracts1.Management.Environment.Delete.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.Environment.Delete.route) }
            Self.record("SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Test.Create.route", expected: 3) {
                Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Test.Create.route)
            }
            Self.record("SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Get.route", expected: 3) {
                Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Get.route)
            }
            Self.record("SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Replace.route", expected: 3) {
                Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Replace.route)
            }
            Self.record("SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Delete.route", expected: 3) {
                Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.CustomerOtel.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("SvixContracts1.Management.EnvironmentSettings.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.Get.route) }
            Self.record("SvixContracts1.Management.EnvironmentSettings.Replace.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.Replace.route) }
            Self.record("SvixContracts1.Management.EnvironmentSettings.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.Management.EnvironmentSettings.Update.route) }
            Self.record("SvixContracts1.Management.Organization.Member.Get.route", expected: 2) { Benchmark.consume(SvixContracts1.Management.Organization.Member.Get.route) }
            Self.record("SvixContracts1.App.AlertEmail.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.App.AlertEmail.Update.route) }
            Self.record("SvixContracts1.App.SettingsInternal.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.App.SettingsInternal.Get.route) }
            Self.record("SvixContracts1.App.SettingsInternal.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.App.SettingsInternal.Update.route) }
            Self.record("SvixContracts1.App.Stats.CountActive.Get.route", expected: 2) { Benchmark.consume(SvixContracts1.App.Stats.CountActive.Get.route) }
            Self.record("SvixContracts1.App.Stats.Attempts.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Stats.Attempts.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Connector.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Connector.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.SettingsInternal.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.SettingsInternal.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.SettingsInternal.Update.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.SettingsInternal.Update.route) }
            Self.record("SvixContracts1.App.Endpoint.Secret.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Secret.Rotate.Create.route) }
            Self.record("SvixContracts1.App.Endpoint.Secret.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Secret.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Headers.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Headers.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Headers.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Headers.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Headers.Update.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Headers.Update.route) }
            Self.record("SvixContracts1.App.Endpoint.Transformation.Simulate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Transformation.Simulate.Create.route) }
            Self.record("SvixContracts1.App.Endpoint.Transformation.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Transformation.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Transformation.Update.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Transformation.Update.route) }
            Self.record("SvixContracts1.App.Endpoint.Oauth.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Oauth.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Oauth.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Oauth.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Oauth.Delete.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Oauth.Delete.route) }
            Self.record("SvixContracts1.App.Endpoint.Ca.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Ca.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Ca.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Ca.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Mtls.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Mtls.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.Mtls.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Mtls.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Mtls.Delete.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Mtls.Delete.route) }
            Self.record("SvixContracts1.App.Endpoint.Stats.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Stats.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.AttemptStats.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.AttemptStats.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.RateLimitStatus.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.RateLimitStatus.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.AutoConfig.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.AutoConfig.Rotate.Create.route) }
            Self.record("SvixContracts1.App.Endpoint.AutoConfig.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.AutoConfig.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.AutoConfig.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.AutoConfig.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Msg.TestAttempt.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Msg.TestAttempt.Create.route) }
            Self.record("SvixContracts1.App.Endpoint.Msg.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Msg.Get.route) }
            Self.record("SvixContracts1.App.Endpoint.GetAppIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Endpoint.GetAppIdQuery.route) }
            Self.record("SvixContracts1.App.Endpoint.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Endpoint.Create.route) }
            Self.record("SvixContracts1.App.Endpoint.GetAppIdEndpointId.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Endpoint.GetAppIdEndpointId.route) }
            Self.record("SvixContracts1.App.Endpoint.Replace.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Endpoint.Replace.route) }
            Self.record("SvixContracts1.App.Endpoint.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Endpoint.Update.route) }
            Self.record("SvixContracts1.App.Endpoint.Delete.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Endpoint.Delete.route) }
            Self.record("SvixContracts1.App.Endpoint.CancelMsgs.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.CancelMsgs.route) }
            Self.record("SvixContracts1.App.Endpoint.ReplayMissing.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.ReplayMissing.route) }
            Self.record("SvixContracts1.App.Endpoint.BulkReplay.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.BulkReplay.route) }
            Self.record("SvixContracts1.App.Endpoint.Recover.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.Recover.route) }
            Self.record("SvixContracts1.App.Endpoint.SendExample.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Endpoint.SendExample.route) }
            Self.record("SvixContracts1.App.McpEvents.Subscribe.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.McpEvents.Subscribe.Create.route) }
            Self.record("SvixContracts1.App.McpEvents.Unsubscribe.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.McpEvents.Unsubscribe.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("SvixContracts1.App.McpEvents.Poll.Unsubscribe.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.McpEvents.Poll.Unsubscribe.Create.route) }
            Self.record("SvixContracts1.App.McpEvents.Poll.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.McpEvents.Poll.Create.route) }
            Self.record("SvixContracts1.App.Msg.Batch.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.Batch.Create.route) }
            Self.record("SvixContracts1.App.Msg.Precheck.Active.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.Precheck.Active.Create.route) }
            Self.record("SvixContracts1.App.Msg.Content.Delete.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Msg.Content.Delete.route) }
            Self.record("SvixContracts1.App.Msg.BulkExpunge.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.BulkExpunge.Create.route) }
            Self.record("SvixContracts1.App.Msg.Search.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.Search.Create.route) }
            Self.record("SvixContracts1.App.Msg.ExpungeAllContents.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Msg.ExpungeAllContents.Create.route) }
            Self.record("SvixContracts1.App.Msg.Raw.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Msg.Raw.Get.route) }
            Self.record("SvixContracts1.App.Msg.Endpoint.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Msg.Endpoint.Get.route) }
            Self.record("SvixContracts1.App.Msg.Endpoint.Resend.route", expected: 5) { Benchmark.consume(SvixContracts1.App.Msg.Endpoint.Resend.route) }
            Self.record("SvixContracts1.App.Msg.Attempt.Headers.Get.route", expected: 5) { Benchmark.consume(SvixContracts1.App.Msg.Attempt.Headers.Get.route) }
            Self.record("SvixContracts1.App.Msg.Attempt.Content.Delete.route", expected: 5) { Benchmark.consume(SvixContracts1.App.Msg.Attempt.Content.Delete.route) }
            Self.record("SvixContracts1.App.Msg.Attempt.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Msg.Attempt.Get.route) }
            Self.record("SvixContracts1.App.Msg.GetAppIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.GetAppIdQuery.route) }
            Self.record("SvixContracts1.App.Msg.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.Create.route) }
            Self.record("SvixContracts1.App.Msg.GetAppIdMsgId.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Msg.GetAppIdMsgId.route) }
            Self.record("SvixContracts1.App.Events.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Events.Get.route) }
            Self.record("SvixContracts1.App.Attempt.Endpoint.Count.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Attempt.Endpoint.Count.Get.route) }
            Self.record("SvixContracts1.App.Attempt.Endpoint.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Attempt.Endpoint.Get.route) }
            Self.record("SvixContracts1.App.Attempt.Msg.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Attempt.Msg.Get.route) }
            Self.record("SvixContracts1.App.Integration.Key.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Integration.Key.Rotate.Create.route) }
            Self.record("SvixContracts1.App.Integration.GetAppIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Integration.GetAppIdQuery.route) }
            Self.record("SvixContracts1.App.Integration.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Integration.Create.route) }
            Self.record("SvixContracts1.App.Integration.GetAppIdIntegId.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Integration.GetAppIdIntegId.route) }
            Self.record("SvixContracts1.App.Integration.Replace.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Integration.Replace.route) }
            Self.record("SvixContracts1.App.Integration.Delete.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Integration.Delete.route) }
            Self.record("SvixContracts1.App.Autoconfig.Endpoint.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Autoconfig.Endpoint.Replace.route) }
            Self.record("SvixContracts1.App.Autoconfig.Destination.Replace.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Autoconfig.Destination.Replace.route) }
            Self.record("SvixContracts1.App.Autoconfig.GetAppIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Autoconfig.GetAppIdQuery.route) }
            Self.record("SvixContracts1.App.Autoconfig.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Autoconfig.Create.route) }
            Self.record("SvixContracts1.App.Autoconfig.GetAppIdAutoconfigId.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Autoconfig.GetAppIdAutoconfigId.route) }
            Self.record("SvixContracts1.App.Autoconfig.Delete.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Autoconfig.Delete.route) }
            Self.record("SvixContracts1.App.Autoconfig.Rotate.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Autoconfig.Rotate.route) }
            Self.record("SvixContracts1.App.Destination.Transformation.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Transformation.Get.route) }
            Self.record("SvixContracts1.App.Destination.Transformation.Update.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Transformation.Update.route) }
            Self.record("SvixContracts1.App.Destination.Secret.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Secret.Rotate.Create.route) }
            Self.record("SvixContracts1.App.Destination.Secret.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Secret.Get.route) }
            Self.record("SvixContracts1.App.Destination.Headers.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Headers.Get.route) }
            Self.record("SvixContracts1.App.Destination.Headers.Update.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Headers.Update.route) }
            Self.record("SvixContracts1.App.Destination.LastAckedEvent.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.LastAckedEvent.Get.route) }
            Self.record("SvixContracts1.App.Destination.NextEvent.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.NextEvent.Get.route) }
            Self.record("SvixContracts1.App.Destination.Attempt.GetAppIdDestinationIdQuery.route", expected: 4) {
                Benchmark.consume(SvixContracts1.App.Destination.Attempt.GetAppIdDestinationIdQuery.route)
            }
            Self.record("SvixContracts1.App.Destination.Attempt.GetAppIdDestinationIdAttemptId.route", expected: 4) {
                Benchmark.consume(SvixContracts1.App.Destination.Attempt.GetAppIdDestinationIdAttemptId.route)
            }
            Self.record("SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Create.route", expected: 5) {
                Benchmark.consume(SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Create.route)
            }
            Self.record("SvixContracts1.App.Destination.PollingEndpoint.Token.Get.route", expected: 5) { Benchmark.consume(SvixContracts1.App.Destination.PollingEndpoint.Token.Get.route) }
            Self.record("SvixContracts1.App.Destination.GetAppIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Destination.GetAppIdQuery.route) }
            Self.record("SvixContracts1.App.Destination.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Destination.Create.route) }
            Self.record("SvixContracts1.App.Destination.GetAppIdDestinationId.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Destination.GetAppIdDestinationId.route) }
            Self.record("SvixContracts1.App.Destination.Replace.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Destination.Replace.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("SvixContracts1.App.Destination.Update.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Destination.Update.route) }
            Self.record("SvixContracts1.App.Destination.Delete.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Destination.Delete.route) }
            Self.record("SvixContracts1.App.Destination.SendExample.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.SendExample.route) }
            Self.record("SvixContracts1.App.Destination.ForceRetry.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.ForceRetry.route) }
            Self.record("SvixContracts1.App.Destination.Skip.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Destination.Skip.route) }
            Self.record("SvixContracts1.App.Poller.Consumer.Seek.route", expected: 5) { Benchmark.consume(SvixContracts1.App.Poller.Consumer.Seek.route) }
            Self.record("SvixContracts1.App.Poller.Consumer.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.Poller.Consumer.Get.route) }
            Self.record("SvixContracts1.App.Poller.Get.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Poller.Get.route) }
            Self.record("SvixContracts1.App.PollingEndpoint.Consumer.Get.route", expected: 4) { Benchmark.consume(SvixContracts1.App.PollingEndpoint.Consumer.Get.route) }
            Self.record("SvixContracts1.App.PollingEndpoint.Consumer.Commit.route", expected: 5) { Benchmark.consume(SvixContracts1.App.PollingEndpoint.Consumer.Commit.route) }
            Self.record("SvixContracts1.App.Inbound.RotateUrl.Create.route", expected: 3) { Benchmark.consume(SvixContracts1.App.Inbound.RotateUrl.Create.route) }
            Self.record("SvixContracts1.App.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts1.App.GetQuery.route) }
            Self.record("SvixContracts1.App.Create.route", expected: 2) { Benchmark.consume(SvixContracts1.App.Create.route) }
            Self.record("SvixContracts1.App.GetAppId.route", expected: 2) { Benchmark.consume(SvixContracts1.App.GetAppId.route) }
            Self.record("SvixContracts1.App.Replace.route", expected: 2) { Benchmark.consume(SvixContracts1.App.Replace.route) }
            Self.record("SvixContracts1.App.Update.route", expected: 2) { Benchmark.consume(SvixContracts1.App.Update.route) }
            Self.record("SvixContracts1.App.Delete.route", expected: 2) { Benchmark.consume(SvixContracts1.App.Delete.route) }
            Self.record("SvixContracts1.App.AutoConfig.route", expected: 3) { Benchmark.consume(SvixContracts1.App.AutoConfig.route) }
        }
    }
#endif
