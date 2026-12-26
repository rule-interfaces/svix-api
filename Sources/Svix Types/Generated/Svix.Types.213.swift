public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BorderRadiusConfig: Hashable, Sendable, JSON.Coded {
        public var button: Svix.BorderRadiusConfig.Button?
        public var card: Svix.BorderRadiusConfig.Card?
        public var input: Svix.BorderRadiusConfig.Input?

        public init(button: Svix.BorderRadiusConfig.Button? = nil, card: Svix.BorderRadiusConfig.Card? = nil, input: Svix.BorderRadiusConfig.Input? = nil) {
            self.button = button
            self.card = card
            self.input = input
        }
    }
}

extension Svix.BorderRadiusConfig.Button {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "lg": .lg
            case "md": .md
            case "sm": .sm
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .lg: "lg"
        case .md: "md"
        case .sm: "sm"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Svix.BorderRadiusConfig.Card {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "lg": .lg
            case "md": .md
            case "sm": .sm
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .lg: "lg"
        case .md: "md"
        case .sm: "sm"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Svix.BorderRadiusConfig.Input {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "lg": .lg
            case "md": .md
            case "sm": .sm
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .lg: "lg"
        case .md: "md"
        case .sm: "sm"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Svix.BorderRadiusConfig {
    public enum Button: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lg
        case md
        case sm
        case full
        case other(String)
    }
}

extension Svix.BorderRadiusConfig {
    public enum Card: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lg
        case md
        case sm
        case full
        case other(String)
    }
}

extension Svix.BorderRadiusConfig {
    public enum Input: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lg
        case md
        case sm
        case full
        case other(String)
    }
}
