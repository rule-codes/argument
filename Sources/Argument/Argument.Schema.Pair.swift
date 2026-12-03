extension Argument.Schema {

    public struct Pair<First: Argument.Schema.Node, Second: Argument.Schema.Node>: Sendable {

        public let first: First

        public let second: Second

        @inlinable
        public init(_ first: First, _ second: Second) {
            self.first = first
            self.second = second
        }
    }
}

extension Argument.Schema.Pair: Argument.Schema.Node {

    @inlinable
    public func accept<Visitor: Argument.Schema.Visitor>(
        _ visitor: inout Visitor
    ) throws(Visitor.Failure) {
        try first.accept(&visitor)
        try second.accept(&visitor)
    }
}
