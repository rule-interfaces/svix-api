import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomStringsOverride: Hashable, Sendable, JSON.Coded {
        @Named("channelsOne")
        public var channelsOne: String?
        @Named("channelsMany")
        public var channelsMany: String?
        @Named("channelsHelp")
        public var channelsHelp: String?

        public init(channelsOne: String? = nil, channelsMany: String? = nil, channelsHelp: String? = nil) {
            self.channelsOne = channelsOne
            self.channelsMany = channelsMany
            self.channelsHelp = channelsHelp
        }
    }
}
