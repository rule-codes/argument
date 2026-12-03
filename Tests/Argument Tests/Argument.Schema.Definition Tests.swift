import Argument_Test_Support
import Testing

@testable import Argument

private struct Fixture: Sendable {}

extension Argument.Schema.Definition<Fixture, Argument.Schema.Empty> {
    @Suite
    struct `Argument schemas visit declared nodes in order` {
        @Suite
        struct `Schema traversal preserves declaration order and handles empty or mixed nodes` {
            @Test func `accept walks nodes in declaration order`() throws(Argument.Name.Long.Error) {
                let count = try Argument.Name.Long("count")
                let verbose = try Argument.Name.Long("verbose")
                let definition = Argument.Schema.Definition<Fixture, _> {
                    Argument.Positional<String>(name: "phrase", placeholder: "phrase")
                    Argument.Option<Int>(name: .long(count), placeholder: "count")
                    Argument.Flag(name: .long(verbose))
                }
                var recording = Argument.Schema.Recording()
                definition.accept(&recording)
                #expect(recording.events == [.positional, .option, .flag])
            }

            @Test func `empty schema produces empty event list`() {
                let definition = Argument.Schema.Definition<Fixture, _> {}
                var recording = Argument.Schema.Recording()
                definition.accept(&recording)
                #expect(recording.events.isEmpty)
            }

            @Test func `schema with all node kinds visits each kind`() throws(Argument.Name.Long
                .Error)
            {
                let o = try Argument.Name.Long("o")
                let f = try Argument.Name.Long("f")
                let definition = Argument.Schema.Definition<Fixture, _> {
                    Argument.Positional<String>(name: "p", placeholder: "p")
                    Argument.Option<Int>(name: .long(o), placeholder: "o")
                    Argument.Flag(name: .long(f))
                    Argument.Group<Fixture>(name: "g")
                    Argument.Subcommand<Fixture>(name: "s")
                }
                var recording = Argument.Schema.Recording()
                definition.accept(&recording)
                #expect(recording.events == [.positional, .option, .flag, .group, .subcommand])
            }
        }

        @Suite struct `No argument schema definition boundary cases are defined` {}

        @Suite struct `No argument schema definition integration cases are defined` {}
    }
}
