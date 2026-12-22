extension Argument.Subcommand {

    public struct Choice: Sendable {

        public let declarations: [Argument.Subcommand<S>]

        @inlinable
        public init(declarations: [Argument.Subcommand<S>]) {
            self.declarations = declarations
        }
    }
}

extension Argument.Subcommand.Choice: Swift.Equatable where S: Swift.Equatable {}
extension Argument.Subcommand.Choice: Swift.Hashable where S: Swift.Hashable {}
