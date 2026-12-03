extension Argument.Schema {

    @resultBuilder
    public enum Builder {

        @inlinable
        public static func buildBlock() -> Argument.Schema.Empty {
            Argument.Schema.Empty()
        }

        @inlinable
        public static func buildPartialBlock<Node: Argument.Schema.Node>(first: Node) -> Node {
            first
        }

        @inlinable
        public static func buildPartialBlock<Accumulated: Argument.Schema.Node, Next: Argument.Schema.Node>(
            accumulated: Accumulated,
            next: Next
        ) -> Argument.Schema.Pair<Accumulated, Next> {
            Argument.Schema.Pair(accumulated, next)
        }
    }
}
