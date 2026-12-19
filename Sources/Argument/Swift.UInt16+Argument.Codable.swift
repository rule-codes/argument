extension Swift.UInt16: Argument.Codable {

    @inlinable
    public init?(argument: String) {
        self.init(argument)
    }

    @inlinable
    public var argument: String {
        String(self)
    }
}
