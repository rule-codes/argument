extension Argument.Schema {

    public struct Empty: Sendable {

        @inlinable
        public init() {}
    }
}

extension Argument.Schema.Empty: Argument.Schema.Node {

    @inlinable
    public func accept<Visitor: Argument.Schema.Visitor>(
        _ visitor: inout Visitor
    ) throws(Visitor.Failure) {}
}

extension Argument.Schema.Empty: Swift.Equatable {}
extension Argument.Schema.Empty: Swift.Hashable {}
