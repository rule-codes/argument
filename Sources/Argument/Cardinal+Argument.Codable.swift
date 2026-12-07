extension Cardinal: Argument.Codable {

    @inlinable
    public init?(argument: String) {
        guard let value = UInt(argument) else { return nil }
        self.init(value)
    }

    @inlinable
    public var argument: String {
        String(rawValue)
    }
}
