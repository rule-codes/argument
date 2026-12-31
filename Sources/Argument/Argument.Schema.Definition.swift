extension Argument.Schema {

    public struct Definition<Root: Sendable, Nodes: Argument.Schema.Node>: Sendable {

        public let nodes: Nodes

        @inlinable
        public init<Failure: Swift::Error>(
            @Argument.Schema.Builder nodes: () throws(Failure) -> Nodes
        ) throws(Failure) {
            self.nodes = try nodes()
        }
    }
}

extension Argument.Schema.Definition {

    @inlinable
    public func accept<Visitor: Argument.Schema.Visitor>(
        _ visitor: inout Visitor
    ) throws(Visitor.Failure) {
        try nodes.accept(&visitor)
    }
}

extension Argument.Schema.Definition: Swift.Equatable where Root: Swift.Equatable, Nodes: Swift.Equatable {}
extension Argument.Schema.Definition: Swift.Hashable where Root: Swift.Hashable, Nodes: Swift.Hashable {}
