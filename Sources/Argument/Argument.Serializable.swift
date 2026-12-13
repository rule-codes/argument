extension Argument {

    public protocol Serializable: Sendable {

        var argument: String { get }
    }
}
