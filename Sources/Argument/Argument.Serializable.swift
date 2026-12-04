extension Argument {

    public protocol Serializable: Sendable {

        var argument: String { get }
    }
}

extension Argument.Serializable {

    @available(*, deprecated, renamed: "argument")
    public var argumentDescription: String {
        argument
    }
}
