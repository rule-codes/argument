extension Argument {

    public protocol Serializable: Sendable {

        var argumentDescription: String { get }
    }
}
