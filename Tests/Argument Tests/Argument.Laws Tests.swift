import Argument
import Argument_Test_Support
import Testing

@Suite
struct `Argument.Laws Tests` {

    @Test(arguments: ["42", "-7", "not a number", ""])
    func `parsing the same text twice gives the same value`(text: String) {
        #expect(Argument.Laws.parse(text, as: Int.self))
    }

    @Test
    func `equal values write the same text`() {
        #expect(Argument.Laws.serialize(7, 7))
        #expect(Argument.Laws.serialize(7, 8))
    }

    @Test
    func `a value's text parses back to the value`() {
        #expect(Argument.Laws.roundtrip(Int.min))
        #expect(Argument.Laws.roundtrip("two words"))
        #expect(Argument.Laws.roundtrip(true))
    }

    @Test
    func `a schema shows a visitor the same parts each time`() {
        #expect(Argument.Laws.walk(Argument.Flag(name: .literal(long: "verbose"))))
        #expect(
            Argument.Laws.visit(
                Argument.Flag(name: .literal(long: "verbose")),
                with: Argument.Schema.Recording()
            )
        )
    }
}

#if Finite
    private enum Operation: Argument.Flag.Enumerable, CaseIterable {
        case add
        case multiply

        static func name(for value: Self) -> Argument.Name.Long {
            switch value {
            case .add: .literal("add")
            case .multiply: .literal("multiply")
            }
        }

        static func help(for value: Self) -> Argument.Help {
            switch value {
            case .add: .init(abstract: "Add operands.")
            case .multiply: .init(abstract: "Multiply operands.")
            }
        }
    }

    extension `Argument.Laws Tests` {
        @Test
        func `each case of an enumerable flag has its own name`() {
            #expect(Argument.Laws.names(Operation.self))
        }
    }
#endif
