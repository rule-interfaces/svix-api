import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomColorPalette: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        @Named("backgroundPrimary")
        public var backgroundPrimary: String?
        @Named("backgroundSecondary")
        public var backgroundSecondary: String?
        @Named("backgroundHover")
        public var backgroundHover: String?
        @Named("textPrimary")
        public var textPrimary: String?
        @Named("textSecondary")
        public var textSecondary: String?
        @Named("textDanger")
        public var textDanger: String?
        @Named("interactiveAccent")
        public var interactiveAccent: String?
        @Named("navigationAccent")
        public var navigationAccent: String?
        @Named("buttonPrimary")
        public var buttonPrimary: String?
        @Named("borderPrimary")
        public var borderPrimary: String?

        public init(
            primary: String? = nil,
            backgroundPrimary: String? = nil,
            backgroundSecondary: String? = nil,
            backgroundHover: String? = nil,
            textPrimary: String? = nil,
            textSecondary: String? = nil,
            textDanger: String? = nil,
            interactiveAccent: String? = nil,
            navigationAccent: String? = nil,
            buttonPrimary: String? = nil,
            borderPrimary: String? = nil
        ) {
            self.primary = primary
            self.backgroundPrimary = backgroundPrimary
            self.backgroundSecondary = backgroundSecondary
            self.backgroundHover = backgroundHover
            self.textPrimary = textPrimary
            self.textSecondary = textSecondary
            self.textDanger = textDanger
            self.interactiveAccent = interactiveAccent
            self.navigationAccent = navigationAccent
            self.buttonPrimary = buttonPrimary
            self.borderPrimary = borderPrimary
        }
    }
}
