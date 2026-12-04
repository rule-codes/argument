extension Swift.Optional: Argument.Serializable where Wrapped: Argument.Serializable {

    @inlinable
    public var argument: String {
        switch self {
        case .some(let value):
            return value.argument

        case .none:
            return ""
        }
    }
}
