public import Svix

extension Svix.API {
    public static func served(_ api: Svix.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
