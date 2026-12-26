import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomThemeOverride: Hashable, Sendable, JSON.Coded {
        @Named("borderRadius")
        public var borderRadius: Svix.BorderRadiusConfig?
        @Named("fontSize")
        public var fontSize: Svix.FontSizeConfig?

        public init(borderRadius: Svix.BorderRadiusConfig? = nil, fontSize: Svix.FontSizeConfig? = nil) {
            self.borderRadius = borderRadius
            self.fontSize = fontSize
        }
    }
}
