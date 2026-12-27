#if (os(macOS) || os(Linux)) && !DEBUG
    import Argument
    import Benchmark
    import Pair
    import Testing

    struct Tally: Argument.Schema.Visitor {
        var visits = 0

        mutating func visit<V: Sendable & Equatable>(positional: Argument.Positional<V>) { visits += 1 }
        mutating func visit<V: Sendable & Equatable>(option: Argument.Option<V>) { visits += 1 }
        mutating func visit(flag: Argument.Flag) { visits += 1 }
        mutating func visit<G: Sendable>(group: Argument.Group<G>) { visits += 1 }
        mutating func visit<S: Sendable>(subcommand: Argument.Subcommand<S>) { visits += 1 }
    }

    extension Allocations {
        @Test
        func `Argument nodes accept a visitor`() throws {
            let name = Argument.Name.long(try Argument.Name.Long("verbose"))
            let flag = Argument.Flag(name: name)
            let group = Argument.Group<Int>(name: "group")
            let option = Argument.Option<Int>(name: name, placeholder: "n")
            let positional = Argument.Positional<Int>(name: "file", placeholder: "path")
            let subcommand = Argument.Subcommand<Int>(name: "run")
            let empty = Argument.Schema.Empty()
            let pair = Pair(flag, empty)
            let definition = Argument.Schema.Definition<Int, Argument.Flag> { flag }
            Self.record("Argument.Flag.accept(_:)", expected: 0) {
                var tally = Tally()
                flag.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Group.accept(_:)", expected: 0) {
                var tally = Tally()
                group.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Option.accept(_:)", expected: 0) {
                var tally = Tally()
                option.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Positional.accept(_:)", expected: 0) {
                var tally = Tally()
                positional.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Subcommand.accept(_:)", expected: 0) {
                var tally = Tally()
                subcommand.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Schema.Empty.accept(_:)", expected: 0) {
                var tally = Tally()
                empty.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Schema.Definition.accept(_:)", expected: 0) {
                var tally = Tally()
                definition.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Pair.accept(_:)", expected: 0) {
                var tally = Tally()
                pair.accept(&tally)
                Benchmark.consume(tally.visits)
            }
            Self.record("Argument.Schema.Builder.buildPartialBlock(accumulated:next:)", expected: 0) {
                Benchmark.consume(Argument.Schema.Builder.buildPartialBlock(accumulated: group, next: empty).first)
            }
        }

        @Test
        func `Argument values without generated inputs`() throws {
            let name = Argument.Name.long(try Argument.Name.Long("verbose"))
            let variable = Argument.Environment.Variable.Name(_unchecked: "VERBOSE")
            let position = Argument.Position(argvIndex: 2, byteOffset: 5)
            let error = Argument.Error.missingSubcommand(position: position)
            let start: Text.Position = 0
            let end: Text.Position = 6
            let range = try Text.Range(start: start, end: end)
            let cardinal = Cardinal(42)
            Self.record(
                "Argument.Option.init(name: Argument.Name, placeholder: String, arity: Argument.Arity, visibility: Argument.Visibility, help: Argument.Help, environment: [Argument.Environment.Variable.Name])",
                expected: 1
            ) {
                Benchmark.consume(Argument.Option<Int>(name: name, placeholder: "n", environment: [variable]))
            }
            Self.record("Argument.Position.init(argvIndex:byteOffset:)", expected: 0) {
                Benchmark.consume(Argument.Position(argvIndex: 2, byteOffset: 5))
            }
            Self.record("Argument.Token.init(kind:range:)", expected: 0) {
                Benchmark.consume(Argument.Token(kind: .separator, range: range))
            }
            Self.record("Argument.Error.position", expected: 0) { Benchmark.consume(error.position) }
            Self.record("Argument.Error.severity", expected: 0) { Benchmark.consume(error.severity) }
            Self.record("Cardinal.argument", expected: 1) { Benchmark.consume(cardinal.argument) }
        }
    }
#endif
