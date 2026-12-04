extension Swift.Double: Argument.Codable {

    @inlinable
    public init?(argument: String) {
        self.init(argument)
    }

    @inlinable
    public var argument: String {
        String(self)
    }
}
