public import Argument

#if Finite
    import Finite_Test_Support
#endif

extension Argument {
    public enum Laws {}
}

extension Argument.Laws {
    public static func parse<Value: Argument.Parseable & Equatable>(_ text: Swift.String, as type: Value.Type) -> Bool {
        Value(argument: text) == Value(argument: text)
    }

    public static func serialize<Value: Argument.Serializable & Equatable>(_ first: Value, _ second: Value) -> Bool {
        first != second || first.argument == second.argument
    }

    public static func roundtrip<Value: Argument.Codable & Equatable>(_ value: Value) -> Bool {
        Value(argument: value.argument) == value
    }

    public static func walk<Node: Argument.Schema.Node>(_ node: Node) -> Bool {
        var first = Argument.Schema.Recording()
        var second = Argument.Schema.Recording()
        node.accept(&first)
        node.accept(&second)
        return first.events == second.events
    }

    public static func visit<Visitor: Argument.Schema.Visitor & Equatable, Node: Argument.Schema.Node>(
        _ node: Node,
        with visitor: Visitor
    ) -> Bool {
        var first = visitor
        var second = visitor
        do throws(Visitor.Failure) {
            try node.accept(&first)
            try node.accept(&second)
        } catch {
            return false
        }
        return first == second
    }
}

#if Finite
    extension Argument.Laws {
        public static func names<Value: Argument.Flag.Enumerable>(_ type: Value.Type) -> Bool {
            let cases = Array(Value.allCases)
            return Set(cases.map { Value.name(for: $0).string }).count == cases.count
        }
    }
#endif
