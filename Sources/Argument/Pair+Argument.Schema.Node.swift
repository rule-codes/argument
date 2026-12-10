public import Pair

extension Pair: Argument.Schema.Node where First: Argument.Schema.Node, Second: Argument.Schema.Node {

    @inlinable
    public func accept<Visitor: Argument.Schema.Visitor>(
        _ visitor: inout Visitor
    ) throws(Visitor.Failure) {
        try first.accept(&visitor)
        try second.accept(&visitor)
    }
}
