extension Swift.Int32: Argument.Codable {

    @inlinable
    public init?(argument: String) {
        self.init(argument)
    }

    @inlinable
    public var argument: String {
        String(self)
    }
}
