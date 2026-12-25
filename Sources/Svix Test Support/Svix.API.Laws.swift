public import Svix

extension Svix.API {
    @frozen
    public enum Laws {}
}

extension Svix.API.Laws {
    public static func reads(_ call: Svix.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Svix.API.router)
    }
}
